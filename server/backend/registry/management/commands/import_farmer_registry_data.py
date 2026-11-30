import csv
from pathlib import Path

from django.core.management.base import BaseCommand, CommandError

from registry.models import (
    Province, District, AgriculturalBlock, AgriculturalCamp,
    Constituency, Ward, VeterinaryCamp, Chief, FieldAttribute, Farmer,
)


class Command(BaseCommand):
    help = "Import supplied Farmer Registry reference CSV datasets and optional sample farmers."

    def add_arguments(self, parser):
        parser.add_argument("--data-dir", type=str, default=None,
                           help="Directory containing the supplied CSV files. Defaults to backend/data.")

    def handle(self, *args, **opts):
        data = Path(opts["data_dir"]).resolve() if opts.get("data_dir") else Path(__file__).resolve().parents[4] / "data"

        def rows(filename, required=True):
            path = data / filename
            if not path.exists():
                if required:
                    raise CommandError(f"Missing required CSV file: {path}")
                self.stdout.write(self.style.WARNING(f"Optional file not found; skipped: {filename}"))
                return []
            with path.open(encoding="utf-8-sig", newline="") as f:
                return list(csv.DictReader(f))

        def upsert(model, source_id, code, name, **extra):
            obj, created = model.objects.update_or_create(
                source_id=str(source_id),
                defaults={"code": str(code or ""), "name": str(name or ""), **extra},
            )
            return obj, created

        stats = {}
        for r in rows("3_geo_province_district_block_camp.csv"):
            p, _ = upsert(Province, r["Province ID"], r["Province Code"], r["Province"])
            d, _ = upsert(District, r["District ID"], r["District Code"], r["District"], province=p)
            b, _ = upsert(AgriculturalBlock, r["Block ID"], r["Block Code"], r["Block"], district=d)
            upsert(AgriculturalCamp, r["Camp ID"], r["Camp Code"], r["Camp"], block=b)
        stats["agricultural_camps"] = AgriculturalCamp.objects.count()

        for r in rows("4_geo_constituency_ward.csv"):
            d = District.objects.get(source_id=str(r["District ID"]))
            c, _ = upsert(Constituency, r["Constituency ID"], r["Constituency Code"], r["Constituency"], district=d)
            upsert(Ward, r["Ward ID"], r["Ward Code"], r["Ward"], constituency=c)
        stats["wards"] = Ward.objects.count()

        for r in rows("5_geo_veterinary_camps.csv"):
            d = District.objects.get(source_id=str(r["District ID"]))
            upsert(VeterinaryCamp, r["Vet Camp ID"], r["Vet Camp Code"], r["Veterinary Camp"], district=d)
        stats["veterinary_camps"] = VeterinaryCamp.objects.count()

        for r in rows("6_chiefs.csv"):
            p = Province.objects.get(source_id=str(r["Province ID"]))
            upsert(Chief, r["Chief ID"], r["Chief Code"], r["Chief / Chiefdom"], province=p)
        stats["chiefs"] = Chief.objects.count()

        for r in rows("1_field_attributes.csv"):
            FieldAttribute.objects.update_or_create(
                field_name=r["Field (SZI form)"],
                defaults={
                    "ziamis_source": r.get("ZIAMIS source", ""),
                    "data_type": r.get("Data type", ""),
                    "max_length": r.get("Max length", ""),
                    "allowed_values": r.get("Format / allowed values", ""),
                    "example": r.get("Example", ""),
                    "mandatory_in_ziamis": r.get("Mandatory in ZIAMIS", ""),
                    "notes": r.get("Notes", ""),
                },
            )
        stats["field_attributes"] = FieldAttribute.objects.count()

        sample_rows = rows("2_sample_farmers_100.csv", required=False)
        imported = created_count = updated_count = skipped_count = 0
        for r in sample_rows:
            nrc = (r.get("Farmer NRC") or "").strip()
            phone = (r.get("Phone Number") or "").strip() or None
            if not nrc:
                skipped_count += 1
                continue
            parts = (r.get("Farmer Name") or "").strip().split()
            first = parts[0] if parts else "Sample"
            surname = " ".join(parts[1:]) if len(parts) > 1 else "Farmer"
            vet = VeterinaryCamp.objects.filter(code=(r.get("Vet Camp Code") or "").strip()).first()
            ward = Ward.objects.filter(code=(r.get("Ward Code") or "").strip()).first()
            farmer, created = Farmer.objects.update_or_create(
                nrc=nrc,
                defaults={
                    "first_name": first, "surname": surname,
                    "gender": r.get("Gender", ""), "age_group": r.get("Age Group", ""),
                    "farmer_type": r.get("Farmer Type", ""), "farmer_number": r.get("Farmer Number", ""),
                    "phone": phone, "village": r.get("Village", ""),
                    "household_head_name": r.get("Household Head Name", ""),
                    "farmer_group": r.get("Farmer Group / Cooperative", ""),
                    "home_vet_camp": vet, "ward": ward, "status": "draft",
                },
            )
            imported += 1
            created_count += int(created)
            updated_count += int(not created)

        self.stdout.write(self.style.SUCCESS(
            "Reference-data import completed!\n"
            f"Agricultural camps: {stats['agricultural_camps']}\n"
            f"Wards: {stats['wards']}\n"
            f"Veterinary camps: {stats['veterinary_camps']}\n"
            f"Chiefs: {stats['chiefs']}\n"
            f"Field attributes: {stats['field_attributes']}\n"
            f"Optional sample farmers processed: {imported}\n"
            f"Sample farmers created: {created_count}\n"
            f"Sample farmers updated: {updated_count}\n"
            f"Sample farmer rows skipped (missing NRC): {skipped_count}"
        ))

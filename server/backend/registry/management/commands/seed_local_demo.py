from django.core.management.base import BaseCommand
from django.contrib.auth import get_user_model
from registry.models import OfficerRole, OfficerProfile, OfficerAssignment, ReferenceCategory, ReferenceValue
class Command(BaseCommand):
    help="Create local demo accounts, officer roles and provisional reference lists."
    def handle(self,*args,**kwargs):
        User=get_user_model()
        user,created=User.objects.get_or_create(username="camp.officer",defaults={"email":"camp.officer@example.test","first_name":"Demo","last_name":"Officer"})
        if created: user.set_password("ChangeMe123!"); user.save()
        OfficerProfile.objects.get_or_create(user=user,defaults={"job_title":"Camp Officer","organisation":"Local Demo"})
        roles=[
            ("camp_officer","Camp Officer","vet_camp",["capture_record","submit_record","lookup_farmer"]),
            ("district_supervisor","District Supervisor","district",["lookup_farmer","resolve_duplicate","manage_officers"]),
            ("national_verifier","National Verifier","national",["lookup_farmer","resolve_duplicate"]),
            ("national_system_administrator","National System Administrator","national",["manage_roles","manage_officers"]),
            ("chief_technical_advisor","Chief Technical Advisor","national",["approve_roles","approve_geography"]),
            ("auditor","Auditor","national",["view_audit"]),
            ("dashboard_viewer","Dashboard Viewer","national",["view_dashboard"]),
        ]
        for code,name,level,perms in roles:
            role,_=OfficerRole.objects.get_or_create(code=code,defaults={"name":name,"level":level,"permissions":perms})
            if code=="camp_officer":
                camp=__import__("registry.models",fromlist=["VeterinaryCamp"]).VeterinaryCamp.objects.first()
                if camp: OfficerAssignment.objects.get_or_create(user=user,role=role,level="vet_camp",unit_id=camp.source_id,defaults={"unit_name":camp.name})
        refs={"gender":[("female","Female"),("male","Male"),("other","Other")],
              "consent_method":[("signature","Signature"),("thumbprint","Thumbprint")],
              "farmer_type":[("smallholder","Smallholder"),("commercial","Commercial"),("lead_farmer","Lead Farmer")]}
        for code,items in refs.items():
            cat,_=ReferenceCategory.objects.get_or_create(code=code,defaults={"name":code.replace("_"," ").title()})
            for value,label in items: ReferenceValue.objects.get_or_create(category=cat,code=value,defaults={"label":label})
        self.stdout.write(self.style.SUCCESS("Demo login: camp.officer / ChangeMe123! (change this password immediately)."))

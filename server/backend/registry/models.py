import uuid
from django.conf import settings
from django.db import models

class GeoBase(models.Model):
    source_id = models.CharField(max_length=40, unique=True)
    code = models.CharField(max_length=40, db_index=True)
    name = models.CharField(max_length=255, db_index=True)
    class Meta: abstract = True
    def __str__(self): return self.name

class Province(GeoBase): pass
class District(GeoBase):
    province = models.ForeignKey(Province, on_delete=models.PROTECT, related_name="districts")
class AgriculturalBlock(GeoBase):
    district = models.ForeignKey(District, on_delete=models.PROTECT, related_name="blocks")
class AgriculturalCamp(GeoBase):
    block = models.ForeignKey(AgriculturalBlock, on_delete=models.PROTECT, related_name="camps")
class Constituency(GeoBase):
    district = models.ForeignKey(District, on_delete=models.PROTECT, related_name="constituencies")
class Ward(GeoBase):
    constituency = models.ForeignKey(Constituency, on_delete=models.PROTECT, related_name="wards")
class VeterinaryCamp(GeoBase):
    district = models.ForeignKey(District, on_delete=models.PROTECT, related_name="veterinary_camps")
class Chief(GeoBase):
    province = models.ForeignKey(Province, on_delete=models.PROTECT, related_name="chiefs")

class FieldAttribute(models.Model):
    field_name = models.CharField(max_length=255, unique=True)
    ziamis_source = models.TextField(blank=True)
    data_type = models.CharField(max_length=255, blank=True)
    max_length = models.CharField(max_length=100, blank=True)
    allowed_values = models.TextField(blank=True)
    example = models.TextField(blank=True)
    mandatory_in_ziamis = models.CharField(max_length=50, blank=True)
    notes = models.TextField(blank=True)

class ReferenceCategory(models.Model):
    code = models.SlugField(unique=True)
    name = models.CharField(max_length=120)
    version = models.PositiveIntegerField(default=1)
class ReferenceValue(models.Model):
    category = models.ForeignKey(ReferenceCategory, on_delete=models.CASCADE, related_name="values")
    code = models.CharField(max_length=80)
    label = models.CharField(max_length=160)
    active = models.BooleanField(default=True)
    class Meta: unique_together = ("category", "code")

class OfficerProfile(models.Model):
    user = models.OneToOneField(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="officer_profile")
    phone = models.CharField(
    max_length=20,
    unique=True,
    null=True,
    blank=True
)
    job_title = models.CharField(max_length=160, blank=True)
    organisation = models.CharField(max_length=160, blank=True)
    department = models.CharField(max_length=160, blank=True)

class OfficerRole(models.Model):
    code = models.SlugField(unique=True)
    name = models.CharField(max_length=120)
    level = models.CharField(max_length=30)
    permissions = models.JSONField(default=list)
    builtin = models.BooleanField(default=True)
    approval_status = models.CharField(max_length=20, default="approved")
    active = models.BooleanField(default=True)

class OfficerAssignment(models.Model):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="registry_assignments")
    role = models.ForeignKey(OfficerRole, on_delete=models.PROTECT)
    level = models.CharField(max_length=30)
    unit_id = models.CharField(max_length=40)
    unit_name = models.CharField(max_length=255, blank=True)
    started_at = models.DateTimeField(auto_now_add=True)
    ended_at = models.DateTimeField(null=True, blank=True)
    active = models.BooleanField(default=True)

class RoleRequest(models.Model):
    role = models.ForeignKey(OfficerRole, null=True, blank=True, on_delete=models.SET_NULL)
    requested_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.PROTECT, related_name="role_requests")
    action = models.CharField(max_length=30)
    payload = models.JSONField(default=dict)
    reason = models.TextField(blank=True)
    status = models.CharField(max_length=20, default="pending")
    decided_by = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL, related_name="decided_role_requests")
    created_at = models.DateTimeField(auto_now_add=True)

class Farmer(models.Model):
    STATUS = [(x, x.title()) for x in ["draft","submitted","returned","in_certification","certified","rejected","closed_duplicate","closed_rejected"]]
    uuid = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    first_name = models.CharField(max_length=120)
    middle_name = models.CharField(max_length=120, blank=True)
    surname = models.CharField(max_length=120)
    gender = models.CharField(max_length=30)
    date_of_birth = models.DateField(null=True, blank=True)
    age_group = models.CharField(max_length=80, blank=True)
    farmer_type = models.CharField(max_length=100, blank=True)
    farmer_number = models.CharField(max_length=80, blank=True, db_index=True)
    nrc = models.CharField(max_length=40, unique=True)
    phone = models.CharField(
    max_length=20,
    unique=True,
    null=True,
    blank=True
    )
    email = models.EmailField(blank=True)
    village = models.CharField(max_length=160, blank=True)
    household_head_name = models.CharField(max_length=255, blank=True)
    farmer_group = models.CharField(max_length=255, blank=True)
    home_vet_camp = models.ForeignKey(VeterinaryCamp, null=True, blank=True, on_delete=models.PROTECT)
    ward = models.ForeignKey(Ward, null=True, blank=True, on_delete=models.PROTECT)
    chief = models.ForeignKey(Chief, null=True, blank=True, on_delete=models.PROTECT)
    consent_complete = models.BooleanField(default=False)
    phone_verified = models.BooleanField(default=False)
    status = models.CharField(max_length=30, choices=STATUS, default="draft", db_index=True)
    captured_by = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)
    return_reason = models.TextField(blank=True)
    duplicates_open = models.PositiveIntegerField(default=0)
    closed_as = models.CharField(max_length=40, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

class Farm(models.Model):
    uuid = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    farmer = models.ForeignKey(Farmer, on_delete=models.CASCADE, related_name="farms")
    name = models.CharField(max_length=160, blank=True)
    village = models.CharField(max_length=160, blank=True)
    latitude = models.DecimalField(max_digits=10, decimal_places=7, null=True, blank=True)
    longitude = models.DecimalField(max_digits=10, decimal_places=7, null=True, blank=True)
    location_description = models.TextField(blank=True)
    vet_camp = models.ForeignKey(VeterinaryCamp, null=True, blank=True, on_delete=models.PROTECT)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

class Livestock(models.Model):
    farm = models.ForeignKey(Farm, on_delete=models.CASCADE, related_name="livestock")
    species = models.CharField(max_length=100)
    count = models.PositiveIntegerField(default=0)
    production_type = models.CharField(max_length=100, blank=True)

class FarmerConsent(models.Model):
    farmer = models.OneToOneField(Farmer, on_delete=models.CASCADE, related_name="consent")
    notice_given = models.BooleanField(default=False)
    given = models.BooleanField(default=False)
    method = models.CharField(max_length=30, blank=True)
    recorded_at = models.DateTimeField(null=True, blank=True)
    recorded_by = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)

class StatusEvent(models.Model):
    farmer = models.ForeignKey(Farmer, on_delete=models.CASCADE, related_name="status_events")
    from_status = models.CharField(max_length=30, null=True, blank=True)
    to_status = models.CharField(max_length=30)
    actor = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)
    note = models.TextField(blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

class FieldChange(models.Model):
    farmer = models.ForeignKey(Farmer, on_delete=models.CASCADE, related_name="field_changes")
    field_name = models.CharField(max_length=160)
    actor = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)
    created_at = models.DateTimeField(auto_now_add=True)

class DuplicateCase(models.Model):
    farmer = models.ForeignKey(Farmer, on_delete=models.CASCADE, related_name="duplicate_cases")
    flags = models.JSONField(default=list)
    status = models.CharField(max_length=20, default="open")
    resolution = models.CharField(max_length=40, blank=True)
    reason = models.TextField(blank=True)
    decided_by = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)
    created_at = models.DateTimeField(auto_now_add=True)

class OtpChallenge(models.Model):
    PURPOSE_CHOICES = (("login", "Login"),)
    MODE_CHOICES = (("session", "Session"), ("jwt", "JWT"))

    # phone remains populated for compatibility with the existing generic OTP API.
    phone = models.CharField(max_length=30)
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        null=True,
        blank=True,
        on_delete=models.CASCADE,
        related_name="otp_challenges",
    )
    purpose = models.CharField(max_length=20, default="login", choices=PURPOSE_CHOICES)
    login_mode = models.CharField(max_length=20, default="session", choices=MODE_CHOICES)
    code_hash = models.CharField(max_length=128)
    status = models.CharField(max_length=20, default="sent")
    attempts_left = models.PositiveSmallIntegerField(default=5)
    expires_at = models.DateTimeField()
    verified_at = models.DateTimeField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

class SyncBatch(models.Model):
    batch_uuid = models.UUIDField(unique=True)
    submitted_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.PROTECT)
    result = models.JSONField(default=dict)
    created_at = models.DateTimeField(auto_now_add=True)
class SyncResult(models.Model):
    batch = models.ForeignKey(SyncBatch, on_delete=models.CASCADE, related_name="results")
    farmer_uuid = models.UUIDField()
    outcome = models.CharField(max_length=30)
    response = models.JSONField(default=dict)

class AuditLog(models.Model):
    actor = models.ForeignKey(settings.AUTH_USER_MODEL, null=True, blank=True, on_delete=models.SET_NULL)
    action = models.CharField(max_length=120)
    object_type = models.CharField(max_length=120, blank=True)
    object_id = models.CharField(max_length=80, blank=True)
    metadata = models.JSONField(default=dict)
    created_at = models.DateTimeField(auto_now_add=True)

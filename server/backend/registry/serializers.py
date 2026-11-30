from rest_framework import serializers
from .models import Farmer, Farm, Livestock, StatusEvent, VeterinaryCamp, Ward, Chief

class LivestockSerializer(serializers.ModelSerializer):
    class Meta:
        model = Livestock
        fields = ["id","species","count","production_type"]

class FarmSerializer(serializers.ModelSerializer):
    livestock = LivestockSerializer(many=True, required=False)
    class Meta:
        model = Farm
        fields = ["uuid","name","village","latitude","longitude","location_description","vet_camp","livestock","created_at","updated_at"]
        read_only_fields = ["created_at","updated_at"]
    def create(self, validated_data):
        livestock = validated_data.pop("livestock", [])
        farm = Farm.objects.create(**validated_data)
        for item in livestock: Livestock.objects.create(farm=farm, **item)
        return farm

class FarmerSerializer(serializers.ModelSerializer):
    # Middle names are optional in farmer registration. Accept omitted, empty,
    # or null values, and normalize null to an empty string for non-null DB fields.
    middle_name = serializers.CharField(
        required=False,
        allow_null=True,
        allow_blank=True,
    )
    farms = FarmSerializer(many=True, required=False)
    identity = serializers.SerializerMethodField()

    def validate_middle_name(self, value):
        return value or "" 
    class Meta:
        model = Farmer
        fields = ["uuid","first_name","middle_name","surname","gender","date_of_birth","age_group",
                  "farmer_type","farmer_number","nrc","phone","email","village","household_head_name",
                  "farmer_group","home_vet_camp","ward","chief","consent_complete","phone_verified",
                  "status","captured_by","return_reason","duplicates_open","farms","identity","created_at","updated_at"]
        read_only_fields = ["uuid","status","captured_by","created_at","updated_at","identity"]
    def get_identity(self, obj):
        request = self.context.get("request")
        full = bool(request and request.user.is_superuser)
        return {"nrc": obj.nrc if full else self.mask(obj.nrc), "phone": obj.phone if full else self.mask(obj.phone), "masked": not full}
    @staticmethod
    def mask(value):
        if not value: return ""
        return ("*" * max(0, len(value)-4)) + value[-4:]
    def create(self, validated_data):
        farms = validated_data.pop("farms", [])
        farmer = Farmer.objects.create(**validated_data)
        for farm_data in farms:
            farm_data = farm_data.copy()
            livestock = farm_data.pop("livestock", [])
            farm = Farm.objects.create(farmer=farmer, **farm_data)
            for item in livestock:
                Livestock.objects.create(farm=farm, **item)
        return farmer
    def update(self, instance, validated_data):
        if instance.status not in ("draft","returned"):
            raise serializers.ValidationError({"status":"Only draft or returned records can be edited."})
        if instance.status != "draft" and any(k in validated_data for k in ("nrc","phone","email")):
            raise serializers.ValidationError({"identity":"Identity fields are locked after submission."})
        farms = validated_data.pop("farms", None)
        for key, value in validated_data.items(): setattr(instance,key,value)
        instance.save()
        if farms is not None:
            instance.farms.all().delete()
            for farm_data in farms:
                farm_data = farm_data.copy()
                livestock = farm_data.pop("livestock", [])
                farm = Farm.objects.create(farmer=instance, **farm_data)
                for item in livestock:
                    Livestock.objects.create(farm=farm, **item)
        return instance
# ============================================================
# OPENAPI DOCUMENTATION SERIALIZERS
# ============================================================

class ErrorFieldsSerializer(serializers.Serializer):
    code = serializers.CharField()
    message = serializers.CharField()
    fields = serializers.DictField(
        child=serializers.CharField(),
        required=False
    )


class ErrorResponseSerializer(serializers.Serializer):
    error = ErrorFieldsSerializer()


class LookupResponseSerializer(serializers.Serializer):
    step = serializers.CharField(required=False)
    found = serializers.BooleanField(required=False)
    next = serializers.CharField(required=False)

    outcome = serializers.CharField(required=False)
    farmer = FarmerSerializer(required=False)
    message = serializers.CharField(required=False)


class GenericReadResponseSerializer(serializers.Serializer):
    results = serializers.ListField(required=False)
    count = serializers.IntegerField(required=False)
    next = serializers.CharField(allow_null=True, required=False)
    previous = serializers.CharField(allow_null=True, required=False)
    notice = serializers.CharField(required=False)


class GenericMutationResponseSerializer(serializers.Serializer):
    id = serializers.CharField(required=False)
    status = serializers.CharField(required=False)
    detail = serializers.CharField(required=False)


class ReferenceResponseSerializer(serializers.Serializer):
    version = serializers.IntegerField()
    results = serializers.DictField()


class GeographyItemSerializer(serializers.Serializer):
    id = serializers.CharField()
    code = serializers.CharField(allow_null=True, required=False)
    name = serializers.CharField()


class GeographyResponseSerializer(serializers.Serializer):
    count = serializers.IntegerField(required=False)
    results = GeographyItemSerializer(many=True, required=False)

    id = serializers.CharField(required=False)
    code = serializers.CharField(allow_null=True, required=False)
    name = serializers.CharField(required=False)


class OtpRequestSerializer(serializers.Serializer):
    phone = serializers.CharField(required=False)
    code = serializers.CharField(required=False)


class OtpResponseSerializer(serializers.Serializer):
    id = serializers.IntegerField(required=False)
    phone = serializers.CharField(required=False)
    status = serializers.CharField(required=False)
    expires_at = serializers.DateTimeField(required=False)
    development_code = serializers.CharField(required=False)
    verified = serializers.BooleanField(required=False)
    attempts_left = serializers.IntegerField(required=False)


class DuplicateResolutionRequestSerializer(serializers.Serializer):
    resolution = serializers.ChoiceField(
        choices=[
            "same_farmer",
            "different_person",
            "rejected",
        ]
    )
    reason = serializers.CharField(required=False, allow_blank=True)


class DuplicateResponseSerializer(serializers.Serializer):
    count = serializers.IntegerField(required=False)
    results = serializers.ListField(required=False)

    id = serializers.IntegerField(required=False)
    status = serializers.CharField(required=False)
    resolution = serializers.CharField(required=False)


class OfficerMeResponseSerializer(serializers.Serializer):
    assigned = serializers.BooleanField()
    roles = serializers.ListField()
    permissions = serializers.ListField(
        child=serializers.CharField()
    )
    may_manage_officers = serializers.BooleanField()
    may_resolve_duplicates = serializers.BooleanField()
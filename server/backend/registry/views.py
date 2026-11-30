
import hashlib
import secrets
from datetime import timedelta

from django.contrib.auth import authenticate, login
from django.middleware.csrf import get_token
from django.utils import timezone
from django.http import JsonResponse
from django.db import IntegrityError, transaction
from django.shortcuts import get_object_or_404

from rest_framework import viewsets, status, serializers
from rest_framework.decorators import action, api_view, permission_classes
from rest_framework.permissions import IsAuthenticated, AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView

from drf_spectacular.utils import extend_schema, OpenApiParameter, OpenApiTypes

from .models import *
from .serializers import FarmerSerializer
from .pagination import ContractPagination
from .auth_profile import build_user_profile


# ============================================================
# OPENAPI DOCUMENTATION SERIALIZERS
# ============================================================

class ErrorFieldsSchemaSerializer(serializers.Serializer):
    code = serializers.CharField()
    message = serializers.CharField()
    fields = serializers.DictField(required=False)


class ErrorSchemaSerializer(serializers.Serializer):
    error = ErrorFieldsSchemaSerializer()


class LookupSchemaSerializer(serializers.Serializer):
    step = serializers.CharField(required=False)
    found = serializers.BooleanField(required=False)
    next = serializers.CharField(required=False)
    outcome = serializers.CharField(required=False)
    farmer = FarmerSerializer(required=False)
    message = serializers.CharField(required=False)


class GenericReadSchemaSerializer(serializers.Serializer):
    results = serializers.ListField(required=False)
    count = serializers.IntegerField(required=False)
    next = serializers.CharField(allow_null=True, required=False)
    previous = serializers.CharField(allow_null=True, required=False)
    notice = serializers.CharField(required=False)


class GenericMutationSchemaSerializer(serializers.Serializer):
    id = serializers.CharField(required=False, allow_null=True)
    status = serializers.CharField(required=False)
    detail = serializers.CharField(required=False)


class ReferenceSchemaSerializer(serializers.Serializer):
    version = serializers.IntegerField()
    results = serializers.DictField()


class GeographyItemSchemaSerializer(serializers.Serializer):
    id = serializers.CharField()
    code = serializers.CharField(required=False, allow_null=True)
    name = serializers.CharField()


class GeographySchemaSerializer(serializers.Serializer):
    count = serializers.IntegerField(required=False)
    results = GeographyItemSchemaSerializer(many=True, required=False)
    id = serializers.CharField(required=False)
    code = serializers.CharField(required=False, allow_null=True)
    name = serializers.CharField(required=False)


class OtpRequestSchemaSerializer(serializers.Serializer):
    phone = serializers.CharField(required=False)
    code = serializers.CharField(required=False)


class OtpResponseSchemaSerializer(serializers.Serializer):
    id = serializers.IntegerField(required=False)
    phone = serializers.CharField(required=False)
    status = serializers.CharField(required=False)
    expires_at = serializers.DateTimeField(required=False)
    development_code = serializers.CharField(required=False)
    verified = serializers.BooleanField(required=False)
    attempts_left = serializers.IntegerField(required=False)


class DuplicateResolutionSchemaSerializer(serializers.Serializer):
    resolution = serializers.ChoiceField(choices=["same_farmer", "different_person", "rejected"])
    reason = serializers.CharField(required=False, allow_blank=True)


class DuplicateSchemaSerializer(serializers.Serializer):
    count = serializers.IntegerField(required=False)
    results = serializers.ListField(required=False)
    id = serializers.IntegerField(required=False)
    status = serializers.CharField(required=False)
    resolution = serializers.CharField(required=False)


class OfficerMeSchemaSerializer(serializers.Serializer):
    assigned = serializers.BooleanField()
    roles = serializers.ListField()
    permissions = serializers.ListField(child=serializers.CharField())
    may_manage_officers = serializers.BooleanField()
    may_resolve_duplicates = serializers.BooleanField()


# ============================================================
# COMMON RESPONSE HELPER
# ============================================================

def err(code, message, http=400, fields=None):
    return Response({
        "error": {
            "code": code,
            "message": message,
            "fields": fields or {}
        }
    }, status=http)


# ============================================================
# AUTHENTICATION
# ============================================================

class LoginRequestSerializer(serializers.Serializer):
    username = serializers.CharField()
    password = serializers.CharField(
        write_only=True,
        trim_whitespace=False
    )

@extend_schema(
    auth=[],
    responses={200: dict}
)
@api_view(["GET"])
@permission_classes([AllowAny])
def csrf_token(request):
    return JsonResponse({
        "csrfToken": get_token(request)
    })

@extend_schema(
    request=LoginRequestSerializer,
    auth=[],
    responses={200: dict}
)
@api_view(["POST"])
@permission_classes([AllowAny])
def session_login(request):
    from .auth_otp import LoginStartView
    return LoginStartView.as_view(mode_override="session")(request)


@extend_schema(
    request=None,
    responses={501: ErrorSchemaSerializer},
    description="Device sign-in is currently pending implementation.",
)
class DeviceSignIn(APIView):
    permission_classes = [AllowAny]

    def post(self, request):
        return err(
            "auth_pending",
            "Device sign-in has not been decided in API Contract v0.7.",
            501
        )


# ============================================================
# FARMER MANAGEMENT
# ============================================================

class FarmerViewSet(viewsets.ModelViewSet):

    serializer_class = FarmerSerializer
    pagination_class = ContractPagination
    queryset = Farmer.objects.all().order_by("-created_at")

    lookup_field = "uuid"

    search_fields = [
        "first_name",
        "surname",
        "farmer_number",
        "village"
    ]

    filterset_fields = [
        "status",
        "home_vet_camp"
    ]
    def retrieve(self, request, *args, **kwargs):
        farmer = self.get_object()

        serializer = self.get_serializer(farmer)

        return Response({
             "success": True,
             "message": "Farmer retrieved successfully.",
             "data": serializer.data
    })
    def get_queryset(self):
        qs = super().get_queryset()

        if not self.request.user.is_superuser:
            qs = qs.filter(captured_by=self.request.user)

        mine = self.request.query_params.get("captured_by")

        if mine == "me":
            qs = qs.filter(captured_by=self.request.user)

        return qs

    def create(self, request, *args, **kwargs):

        data = request.data.copy()
        data.pop("status", None)

        ser = self.get_serializer(data=data)
        ser.is_valid(raise_exception=True)

        if Farmer.objects.filter(
            nrc=ser.validated_data.get("nrc")
        ).exists():
            return err(
                "duplicate_nrc",
                "A farmer with this NRC already exists.",
                409
            )

        phone = ser.validated_data.get("phone")

        if phone and Farmer.objects.filter(phone=phone).exists():
            return err(
                "duplicate_phone",
                "A farmer with this phone already exists.",
                409
            )

        farmer = ser.save(captured_by=request.user)

        StatusEvent.objects.create(
            farmer=farmer,
            to_status="draft",
            actor=request.user
        )

        AuditLog.objects.create(
            actor=request.user,
            action="farmer.create",
            object_type="farmer",
            object_id=str(farmer.uuid)
        )

        return Response(
            self.get_serializer(farmer).data,
            status=201
        )

    def partial_update(self, request, *args, **kwargs):

        instance = self.get_object()

        if (
            not request.data.get("updated_at")
            and not request.headers.get("If-Match")
        ):
            return err(
                "precondition_required",
                "Send updated_at or If-Match before changing this record.",
                428
            )

        if (
            request.data.get("updated_at")
            and str(request.data["updated_at"]) != instance.updated_at.isoformat()
        ):
            return Response({
                "error": {
                    "code": "stale_write",
                    "message": "The record changed since it was read.",
                    "fields": {}
                },
                "current": self.get_serializer(instance).data
            }, status=409)

        old = {
            k: v
            for k, v in request.data.items()
            if k not in ("updated_at", "farms")
        }

        response = super().partial_update(
            request,
            *args,
            **kwargs
        )

        if response.status_code < 400:
            for field in old:
                FieldChange.objects.create(
                    farmer=instance,
                    field_name=field,
                    actor=request.user
                )

        return response

    @action(detail=True, methods=["post"])
    def submit(self, request, uuid=None):

        farmer = self.get_object()

        if (
            not request.data.get("updated_at")
            and not request.headers.get("If-Match")
        ):
            return err(
                "precondition_required",
                "Send updated_at before submitting.",
                428
            )

        if farmer.status not in ("draft", "returned"):
            return err(
                "wrong_status",
                "Only a draft or returned farmer can be submitted.",
                409
            )

        gaps = {}

        if not farmer.date_of_birth:
            gaps["date_of_birth"] = "Date of birth is required."

        if not farmer.home_vet_camp_id:
            gaps["home_vet_camp"] = "Home veterinary camp is required."

        if not farmer.farms.exists():
            gaps["farms"] = "At least one farm is required."

        for i, farm in enumerate(farmer.farms.all()):

            if farm.latitude is None or farm.longitude is None:
                gaps[f"farms.{i}.location"] = "Farm GPS location is required."

            if not farm.livestock.exists():
                gaps[f"farms.{i}.livestock"] = "At least one livestock entry is required."

        if not farmer.consent_complete:
            gaps["consent"] = "Consent must be recorded."

        if farmer.duplicates_open:
            gaps["duplicates"] = "Resolve suspected duplicates before submission."

        if gaps:
            return err(
                "invalid",
                "Complete all required fields before submitting.",
                400,
                gaps
            )

        previous = farmer.status

        farmer.status = "submitted"
        farmer.save()

        StatusEvent.objects.create(
            farmer=farmer,
            from_status=previous,
            to_status="submitted",
            actor=request.user
        )

        AuditLog.objects.create(
            actor=request.user,
            action="farmer.submit",
            object_type="farmer",
            object_id=str(farmer.uuid)
        )

        return Response(self.get_serializer(farmer).data)

    @action(detail=True, methods=["get"])
    def history(self, request, uuid=None):

        farmer = self.get_object()

        rows = farmer.status_events.order_by("created_at")

        return Response([
            {
                "from_status": x.from_status,
                "to_status": x.to_status,
                "actor": x.actor.get_full_name() if x.actor else None,
                "created_at": x.created_at
            }
            for x in rows
        ])

    @action(detail=True, methods=["get"])
    def changes(self, request, uuid=None):

        farmer = self.get_object()

        return Response([
            {
                "field": x.field_name,
                "actor": x.actor.get_full_name() if x.actor else None,
                "created_at": x.created_at
            }
            for x in farmer.field_changes.order_by("created_at")
        ])


# ============================================================
# FARMER LOOKUP
# ============================================================

class LookupView(APIView):

    @extend_schema(
        parameters=[
            OpenApiParameter(name="nrc", type=str, location=OpenApiParameter.QUERY, required=False, description="Farmer NRC number."),
            OpenApiParameter(name="phone", type=str, location=OpenApiParameter.QUERY, required=False, description="Farmer phone number."),
        ],
        responses={200: LookupSchemaSerializer, 400: ErrorSchemaSerializer},
    )
    def get(self, request):

        nrc = request.query_params.get("nrc")
        phone = request.query_params.get("phone")

        if not nrc and phone:
            return err(
                "nrc_first",
                "Provide the NRC before the phone number."
            )

        if not nrc:
            return err(
                "invalid",
                "NRC is required.",
                fields={"nrc": "Enter the NRC."}
            )

        matches = Farmer.objects.filter(nrc=nrc)

        if not phone:
            return Response({
                "step": "nrc",
                "found": matches.exists(),
                "next": "give_phone" if matches.exists() else "capture_new"
            })

        farmer = matches.filter(phone=phone).first()

        if farmer:
            return Response({
                "outcome": "match",
                "next": "use_existing",
                "farmer": FarmerSerializer(
                    farmer,
                    context={"request": request}
                ).data
            })

        if matches.exists():
            return Response({
                "outcome": "phone_mismatch",
                "next": "capture_flagged",
                "message": "NRC found but phone does not match."
            })

        return Response({
            "outcome": "not_found",
            "next": "capture_new"
        })


# ============================================================
# GENERIC SIMULATION ENDPOINTS
# ============================================================

class GenericReadView(APIView):

    permission_classes = [IsAuthenticated]

    @extend_schema(responses={200: GenericReadSchemaSerializer})
    def get(self, request):
        return Response({
            "results": [],
            "count": 0,
            "next": None,
            "previous": None,
            "notice": "Local simulation endpoint; populate its data or implement the pending owner-specific rules."
        })

    @extend_schema(
        request=OpenApiTypes.OBJECT,
        responses={202: GenericMutationSchemaSerializer},
    )
    def post(self, request):
        return Response({
            "id": secrets.token_hex(8),
            "status": "pending",
            "detail": "Local simulation accepted; no upstream integration is configured."
        }, status=202)

    @extend_schema(
        request=OpenApiTypes.OBJECT,
        responses={200: GenericMutationSchemaSerializer},
    )
    def patch(self, request, pk=None):
        return Response({
            "id": pk,
            "status": "updated",
            "detail": "Local simulation response."
        })


# ============================================================
# REFERENCE DATA
# ============================================================

class ReferenceView(APIView):

    @extend_schema(responses={200: ReferenceSchemaSerializer})
    def get(self, request):

        categories = ReferenceCategory.objects.prefetch_related("values")

        data = {
            c.code: {
                "version": c.version,
                "values": [
                    {
                        "code": v.code,
                        "label": v.label
                    }
                    for v in c.values.filter(active=True)
                ]
            }
            for c in categories
        }

        return Response({
            "version": 1,
            "results": data
        })


class FieldAttributesView(APIView):
    def get(self, request):
        qs = FieldAttribute.objects.all().order_by("field_name")
        search = request.query_params.get("search")
        if search:
            qs = qs.filter(field_name__icontains=search)
        return Response({
            "count": qs.count(),
            "results": [
                {
                    "field_name": item.field_name,
                    "ziamis_source": item.ziamis_source,
                    "data_type": item.data_type,
                    "max_length": item.max_length,
                    "allowed_values": item.allowed_values,
                    "example": item.example,
                    "mandatory_in_ziamis": item.mandatory_in_ziamis,
                    "notes": item.notes,
                }
                for item in qs
            ]
        })


# ============================================================
# GEOGRAPHY
# ============================================================

class GeographyView(APIView):

    LEVELS = {
        "province": Province,
        "district": District,
        "block": AgriculturalBlock,
        "agricultural_camp": AgriculturalCamp,
        "constituency": Constituency,
        "ward": Ward,
        "vet_camp": VeterinaryCamp,
        "veterinary_camp": VeterinaryCamp,
        "chief": Chief
    }

    @extend_schema(
        parameters=[
            OpenApiParameter(name="level", type=str, location=OpenApiParameter.PATH, required=False, description="Geographical level."),
            OpenApiParameter(name="pk", type=str, location=OpenApiParameter.PATH, required=False, description="Geographical record ID."),
            OpenApiParameter(name="parent", type=str, location=OpenApiParameter.QUERY, required=False, description="Parent geography identifier."),
        ],
        responses={200: GeographySchemaSerializer, 400: ErrorSchemaSerializer, 501: ErrorSchemaSerializer},
    )
    def get(self, request, level=None, pk=None):

        if level == "my-area":
            return err(
                "geo_pending",
                "Officer geography endpoint is pending owner definition.",
                501
            )

        model = self.LEVELS.get(level)

        if not model:
            return err(
                "invalid",
                "Unknown geography level.",
                400
            )

        qs = model.objects.all().order_by("name")

        if pk:
            obj = get_object_or_404(
                qs,
                source_id=str(pk)
            )

            return Response({
                "id": obj.source_id,
                "code": obj.code,
                "name": obj.name
            })

        parent = request.query_params.get("parent")

        # Support cascading dropdowns throughout the geography hierarchy.
        parent_filters = {
            District: "province__source_id",
            AgriculturalBlock: "district__source_id",
            AgriculturalCamp: "block__source_id",
            Constituency: "district__source_id",
            Ward: "constituency__source_id",
            VeterinaryCamp: "district__source_id",
            Chief: "province__source_id",
        }
        if parent and model in parent_filters:
            qs = qs.filter(**{parent_filters[model]: str(parent)})

        search = request.query_params.get("search")
        if search:
            qs = qs.filter(name__icontains=search)

        return Response({
            "count": qs.count(),
            "results": [
                {
                    "id": x.source_id,
                    "code": x.code,
                    "name": x.name
                }
                for x in qs[:500]
            ]
        })


# ============================================================
# OTP
# ============================================================

class OtpView(APIView):

    @extend_schema(
        request=OtpRequestSchemaSerializer,
        responses={201: OtpResponseSchemaSerializer, 200: OtpResponseSchemaSerializer, 400: ErrorSchemaSerializer, 403: ErrorSchemaSerializer, 410: ErrorSchemaSerializer},
    )
    def post(self, request, pk=None):

        if pk:

            challenge = get_object_or_404(
                OtpChallenge,
                pk=pk
            )

            code = str(request.data.get("code", ""))

            if challenge.expires_at < timezone.now():
                return err(
                    "otp_expired",
                    "The code expired. Send a new one.",
                    410
                )

            if challenge.attempts_left <= 0:
                return err(
                    "otp_locked",
                    "Too many attempts. Send a new code.",
                    403
                )

            if hashlib.sha256(code.encode()).hexdigest() != challenge.code_hash:

                challenge.attempts_left -= 1
                challenge.save()

                return Response({
                    "error": {
                        "code": "otp_wrong",
                        "message": "The code is incorrect.",
                        "fields": {}
                    },
                    "attempts_left": challenge.attempts_left
                }, status=400)

            challenge.status = "verified"
            challenge.save()

            return Response({
                "verified": True
            })

        phone = request.data.get("phone")

        if not phone:
            return err(
                "invalid",
                "Phone is required.",
                fields={"phone": "Enter a phone number."}
            )

        code = f"{secrets.randbelow(1000000):06d}"

        challenge = OtpChallenge.objects.create(
            phone=phone,
            code_hash=hashlib.sha256(code.encode()).hexdigest(),
            expires_at=timezone.now() + timedelta(minutes=5)
        )

        # Local-only development convenience:
        # expose code in response when OTP_PROVIDER=admin.
        import os

        payload = {
            "id": challenge.id,
            "phone": phone,
            "status": "sent",
            "expires_at": challenge.expires_at
        }

        if os.getenv("OTP_PROVIDER", "admin") == "admin":
            payload["development_code"] = code

        return Response(payload, status=201)


# ============================================================
# DUPLICATE MANAGEMENT
# ============================================================

class DuplicateView(APIView):

    @extend_schema(responses={200: DuplicateSchemaSerializer})
    def get(self, request):

        qs = DuplicateCase.objects.filter(status="open")

        return Response({
            "count": qs.count(),
            "results": [
                {
                    "id": x.id,
                    "farmer_uuid": x.farmer_id,
                    "flags": x.flags,
                    "status": x.status
                }
                for x in qs
            ]
        })

    @extend_schema(
        request=DuplicateResolutionSchemaSerializer,
        responses={200: DuplicateSchemaSerializer, 400: ErrorSchemaSerializer},
    )
    def post(self, request, pk=None):

        case = get_object_or_404(
            DuplicateCase,
            pk=pk
        )

        resolution = request.data.get("resolution")

        if resolution not in (
            "same_farmer",
            "different_person",
            "rejected"
        ):
            return err(
                "invalid",
                "Invalid resolution."
            )

        case.resolution = resolution
        case.reason = request.data.get("reason", "")
        case.status = "resolved"
        case.decided_by = request.user
        case.save()

        case.farmer.duplicates_open = max(
            0,
            case.farmer.duplicates_open - 1
        )
        case.farmer.save()

        return Response({
            "id": case.id,
            "status": "resolved",
            "resolution": resolution
        })


# ============================================================
# OFFICER INFORMATION
# ============================================================

class OfficerMeView(APIView):

    @extend_schema(responses={200: OfficerMeSchemaSerializer})
    def get(self, request):

        assigns = OfficerAssignment.objects.filter(
            user=request.user,
            active=True
        ).select_related("role")

        roles = [
            {
                "code": a.role.code,
                "name": a.role.name,
                "level": a.level,
                "unit_id": a.unit_id,
                "permissions": a.role.permissions
            }
            for a in assigns
        ]

        perms = sorted({
            p
            for r in roles
            for p in r["permissions"]
        })

        return Response({
            "assigned": bool(roles),
            "roles": roles,
            "permissions": perms,
            "may_manage_officers": "manage_roles" in perms,
            "may_resolve_duplicates": "resolve_duplicate" in perms
        })

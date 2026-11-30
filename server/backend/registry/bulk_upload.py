import logging
from uuid import UUID

from django.db import IntegrityError, transaction
from django.utils import timezone
from rest_framework import serializers, status
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView
from drf_spectacular.utils import extend_schema

from .models import Farmer, SyncBatch, SyncResult, StatusEvent, AuditLog
from .serializers import FarmerSerializer


logger = logging.getLogger(__name__)


class BulkFarmerItemSerializer(serializers.DictField):
    def to_internal_value(self, data):
        if not isinstance(data, dict):
            raise serializers.ValidationError(
                "Each farmer item must be a JSON object."
            )

        client_id = data.get("client_id")
        if not isinstance(client_id, str) or not client_id.strip():
            raise serializers.ValidationError(
                {"client_id": "This field is required."}
            )

        if len(client_id) > 100:
            raise serializers.ValidationError(
                {"client_id": "Must be 100 characters or fewer."}
            )

        return data


class BulkFarmerUploadSerializer(serializers.Serializer):
    batch_id = serializers.UUIDField()
    device_id = serializers.CharField(
        max_length=100,
        required=False,
        allow_blank=True,
    )
    farmers = serializers.ListField(
        child=BulkFarmerItemSerializer(),
        allow_empty=False,
        max_length=100,
    )

    def validate_farmers(self, value):
        if len(value) > 100:
            raise serializers.ValidationError(
                "A batch may contain no more than 100 farmers."
            )

        client_ids = [item["client_id"] for item in value]
        if len(client_ids) != len(set(client_ids)):
            raise serializers.ValidationError(
                "client_id values must be unique within a batch."
            )

        return value


class BulkFarmerUploadView(APIView):
    permission_classes = [IsAuthenticated]

    @extend_schema(
        request=BulkFarmerUploadSerializer,
        responses={200: dict, 400: dict, 401: dict, 409: dict},
        description=(
            "Uploads up to 100 offline-captured farmers. Each item is processed "
            "independently. client_id is used for retry idempotency; batch_id "
            "identifies the upload batch. The response includes a detailed "
            "error_report for records that fail."
        ),
    )
    def post(self, request):
        request_serializer = BulkFarmerUploadSerializer(data=request.data)

        if not request_serializer.is_valid():
            return Response(
                {
                    "success": False,
                    "error": {
                        "code": "INVALID_BATCH",
                        "message": "The batch request is invalid.",
                        "fields": request_serializer.errors,
                    },
                    "error_report": {
                        "failure_stage": "batch_validation",
                        "generated_at": timezone.now().isoformat(),
                        "details": request_serializer.errors,
                    },
                },
                status=status.HTTP_400_BAD_REQUEST,
            )

        data = request_serializer.validated_data
        batch_uuid = data["batch_id"]
        items = data["farmers"]

        # A retry of a completed batch returns its original result.
        existing_batch = SyncBatch.objects.filter(
            batch_uuid=batch_uuid
        ).first()

        if existing_batch:
            if existing_batch.submitted_by_id != request.user.id:
                return Response(
                    {
                        "success": False,
                        "error": {
                            "code": "BATCH_ACCESS_DENIED",
                            "message": (
                                "This batch ID has already been used by another user."
                            ),
                            "fields": {},
                        },
                    },
                    status=status.HTTP_409_CONFLICT,
                )

            if existing_batch.result:
                return Response(
                    existing_batch.result,
                    status=status.HTTP_200_OK,
                )

        batch, _ = SyncBatch.objects.get_or_create(
            batch_uuid=batch_uuid,
            defaults={
                "submitted_by": request.user,
                "result": {},
            },
        )

        results = []
        failed_farmers = []
        created = 0
        duplicates = 0
        failed = 0

        # Build an idempotency map from records successfully processed earlier.
        prior_by_client_id = {}
        prior_results = SyncResult.objects.select_related("batch").filter(
            batch__submitted_by=request.user,
            outcome__in=["created", "duplicate"],
        )

        for sync_result in prior_results:
            stored = sync_result.response or {}
            stored_client_id = stored.get("client_id")

            if stored_client_id:
                prior_by_client_id.setdefault(stored_client_id, stored)

        for item in items:
            client_id = item["client_id"]

            farmer_data = item.copy()
            farmer_data.pop("client_id", None)
            farmer_data.pop("status", None)
            farmer_data.pop("captured_by", None)
            farmer_data.pop("uuid", None)

            # Do not create a second server record for a previously synced client_id.
            prior = prior_by_client_id.get(client_id)
            if prior:
                prior_result = prior.copy()
                prior_result["status"] = "already_processed"
                results.append(prior_result)
                duplicates += 1
                continue

            farmer_serializer = FarmerSerializer(
                data=farmer_data,
                context={"request": request},
            )

            if not farmer_serializer.is_valid():
                validation_errors = farmer_serializer.errors

                result = {
                    "client_id": client_id,
                    "status": "failed",
                    "failure_stage": "validation",
                    "farmer": item,
                    "error": {
                        "code": "VALIDATION_ERROR",
                        "message": "Farmer data failed validation.",
                        "fields": validation_errors,
                    },
                    "failed_at": timezone.now().isoformat(),
                }

                failed += 1
                failed_farmers.append(result)
                results.append(result)

                logger.warning(
                    "Farmer bulk-sync validation failed. "
                    "batch_id=%s client_id=%s errors=%s",
                    batch_uuid,
                    client_id,
                    validation_errors,
                )
                continue

            validated = farmer_serializer.validated_data
            nrc = validated.get("nrc")
            phone = validated.get("phone")

            existing = Farmer.objects.filter(nrc=nrc).first()
            duplicate_reason = "nrc" if existing else None

            if not existing and phone:
                existing = Farmer.objects.filter(phone=phone).first()
                duplicate_reason = "phone" if existing else None

            if existing:
                result = {
                    "client_id": client_id,
                    "status": "duplicate",
                    "server_uuid": str(existing.uuid),
                    "duplicate_field": duplicate_reason,
                }

                duplicates += 1
                SyncResult.objects.create(
                    batch=batch,
                    farmer_uuid=existing.uuid,
                    outcome="duplicate",
                    response=result,
                )
                results.append(result)
                continue

            try:
                # Keep farmer creation and its related audit records atomic.
                with transaction.atomic():
                    farmer = farmer_serializer.save(
                        captured_by=request.user
                    )

                    StatusEvent.objects.create(
                        farmer=farmer,
                        to_status="draft",
                        actor=request.user,
                    )

                    AuditLog.objects.create(
                        actor=request.user,
                        action="farmer.bulk_create",
                        object_type="farmer",
                        object_id=str(farmer.uuid),
                        metadata={
                            "batch_id": str(batch_uuid),
                            "client_id": client_id,
                        },
                    )

                    result = {
                        "client_id": client_id,
                        "status": "created",
                        "server_uuid": str(farmer.uuid),
                    }

                    SyncResult.objects.create(
                        batch=batch,
                        farmer_uuid=farmer.uuid,
                        outcome="created",
                        response=result,
                    )

                created += 1
                results.append(result)

            except IntegrityError:
                # A concurrent request may have created the same NRC or phone.
                logger.exception(
                    "Farmer bulk-sync integrity error. "
                    "batch_id=%s client_id=%s",
                    batch_uuid,
                    client_id,
                )

                existing = Farmer.objects.filter(nrc=nrc).first()
                if not existing and phone:
                    existing = Farmer.objects.filter(phone=phone).first()

                if existing:
                    result = {
                        "client_id": client_id,
                        "status": "duplicate",
                        "server_uuid": str(existing.uuid),
                        "duplicate_field": "nrc_or_phone",
                    }
                    duplicates += 1
                    SyncResult.objects.create(
                        batch=batch,
                        farmer_uuid=existing.uuid,
                        outcome="duplicate",
                        response=result,
                    )
                else:
                    result = {
                        "client_id": client_id,
                        "status": "failed",
                        "failure_stage": "database_save",
                        "farmer": item,
                        "error": {
                            "code": "DATABASE_INTEGRITY_ERROR",
                            "message": (
                                "The farmer could not be saved because of a "
                                "database integrity constraint."
                            ),
                            "fields": {},
                            "technical_details": (
                                "Check the Django server logs using the "
                                "batch_id and client_id."
                            ),
                        },
                        "failed_at": timezone.now().isoformat(),
                    }

                    failed += 1
                    failed_farmers.append(result)

                    # Preserve the existing SyncResult failure-recording behaviour.
                    SyncResult.objects.create(
                        batch=batch,
                        farmer_uuid=UUID(int=0),
                        outcome="failed",
                        response=result,
                    )

                results.append(result)

            except Exception as exc:
                # Do not expose raw exception details to the mobile client.
                # logger.exception records the traceback in the server logs.
                logger.exception(
                    "Unexpected farmer bulk-sync error. "
                    "batch_id=%s client_id=%s",
                    batch_uuid,
                    client_id,
                )

                result = {
                    "client_id": client_id,
                    "status": "failed",
                    "failure_stage": "unexpected_error",
                    "farmer": item,
                    "error": {
                        "code": "UNEXPECTED_SAVE_ERROR",
                        "message": (
                            "An unexpected error occurred while saving "
                            "this farmer."
                        ),
                        "fields": {},
                        "exception_type": type(exc).__name__,
                        "technical_details": (
                            "Check the Django server logs using the "
                            "batch_id and client_id."
                        ),
                    },
                    "failed_at": timezone.now().isoformat(),
                }

                failed += 1
                failed_farmers.append(result)
                results.append(result)

                # Log the failure in SyncResult when possible. If this also fails,
                # the batch-level error_report below still contains the failure.
                try:
                    SyncResult.objects.create(
                        batch=batch,
                        farmer_uuid=UUID(int=0),
                        outcome="failed",
                        response=result,
                    )
                except Exception:
                    logger.exception(
                        "Could not persist failed SyncResult. "
                        "batch_id=%s client_id=%s",
                        batch_uuid,
                        client_id,
                    )

        generated_at = timezone.now().isoformat()

        error_report = {
            "batch_id": str(batch_uuid),
            "generated_at": generated_at,
            "failure_count": len(failed_farmers),
            "summary": {
                "total_records": len(items),
                "successful": created,
                "duplicates": duplicates,
                "failed": failed,
            },
            "failed_records": failed_farmers,
        }

        response_data = {
            "batch_id": str(batch_uuid),
            "total": len(items),
            "created": created,
            "duplicates": duplicates,
            "failed": failed,
            "success": failed == 0,
            "results": results,
            "failed_farmers": failed_farmers,
            "error_report": error_report,
        }

        batch.result = response_data
        batch.save(update_fields=["result"])

        return Response(response_data, status=status.HTTP_200_OK)

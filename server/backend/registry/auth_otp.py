import hashlib
import hmac
import os
import secrets
import urllib.parse
import urllib.request
from datetime import timedelta

from django.conf import settings
from django.contrib.auth import authenticate, login
from django.core.cache import cache
from django.utils import timezone
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework_simplejwt.tokens import RefreshToken

from .models import OtpChallenge, OfficerProfile
from .auth_profile import build_user_profile


OTP_TTL_SECONDS = 300
OTP_MAX_ATTEMPTS = 5
OTP_RESEND_SECONDS = 60


def _otp_digest(code):
    return hmac.new(
        settings.SECRET_KEY.encode("utf-8"),
        code.encode("utf-8"),
        hashlib.sha256,
    ).hexdigest()


def _normalise_zambian_phone(phone):
    value = "".join(ch for ch in str(phone or "") if ch.isdigit() or ch == "+")
    if value.startswith("00"):
        value = "+" + value[2:]
    elif value.startswith("0"):
        value = "+260" + value[1:]
    elif value.startswith("260"):
        value = "+" + value
    elif value and not value.startswith("+"):
        value = "+" + value
    if not value.startswith("+") or len(value) < 11 or len(value) > 16:
        raise ValueError("The registered phone number is not a valid international number.")
    return value


def _send_sms(phone, message):
    provider = os.getenv("SMS_PROVIDER", "africas_talking").lower()

    if provider == "console":
        # Local development only. Do not use this provider in production.
        print("[OTP SMS DEV]", phone, message)
        return

    if provider != "africas_talking":
        raise RuntimeError("Unsupported SMS_PROVIDER. Use africas_talking or console.")

    username = os.getenv("AT_USERNAME", "")
    api_key = os.getenv("AT_API_KEY", "")
    sender_id = os.getenv("AT_SENDER_ID", "")

    if not username or not api_key:
        raise RuntimeError("Africa's Talking SMS credentials are not configured.")

    fields = {
        "username": username,
        "to": phone,
        "message": message,
    }
    if sender_id:
        fields["from"] = sender_id

    request = urllib.request.Request(
        "https://api.africastalking.com/version1/messaging",
        data=urllib.parse.urlencode(fields).encode("utf-8"),
        headers={
            "apiKey": api_key,
            "Accept": "application/json",
            "Content-Type": "application/x-www-form-urlencoded",
        },
        method="POST",
    )

    try:
        with urllib.request.urlopen(request, timeout=15) as response:
            body = response.read().decode("utf-8", errors="replace")
            if response.status < 200 or response.status >= 300:
                raise RuntimeError("SMS provider rejected the message.")
            # Provider-level delivery status may be asynchronous.
            return body
    except Exception as exc:
        raise RuntimeError("Unable to send the verification SMS.") from exc


def _issue_login_otp(user, login_mode):
    try:
        phone = _normalise_zambian_phone(user.officer_profile.phone)
    except (OfficerProfile.DoesNotExist, AttributeError, ValueError):
        raise ValueError("A valid registered mobile number is required for OTP login.")

    throttle_key = f"login-otp-resend:{user.pk}"
    if cache.get(throttle_key):
        raise TimeoutError("Please wait 60 seconds before requesting another code.")

    # Invalidate all previous pending login challenges for this user.
    OtpChallenge.objects.filter(
        user=user, purpose="login", status="sent"
    ).update(status="superseded")

    code = f"{secrets.randbelow(1_000_000):06d}"
    challenge = OtpChallenge.objects.create(
        user=user,
        phone=phone,
        purpose="login",
        login_mode=login_mode,
        code_hash=_otp_digest(code),
        attempts_left=OTP_MAX_ATTEMPTS,
        expires_at=timezone.now() + timedelta(seconds=OTP_TTL_SECONDS),
    )

    try:
        _send_sms(
            phone,
            f"Your Farmer Registry login verification code is {code}. "
            f"It expires in 5 minutes. Do not share this code.",
        )
    except Exception:
        challenge.status = "delivery_failed"
        challenge.save(update_fields=["status"])
        raise

    cache.set(throttle_key, True, timeout=OTP_RESEND_SECONDS)
    return challenge


def _auth_error(code, message, http_status=400):
    return Response({
        "error": {"code": code, "message": message, "fields": {}}
    }, status=http_status)


class LoginStartView(APIView):
    permission_classes = [AllowAny]
    authentication_classes = []
    mode_override = None

    def post(self, request):
        username = request.data.get("username")
        password = request.data.get("password")
        login_mode = self.mode_override or request.data.get("mode") or getattr(settings, "AUTH_MODE", "session")

        if not username or not password:
            return _auth_error("invalid_credentials", "Username and password are required.")
        if login_mode not in ("session", "jwt"):
            return _auth_error("invalid_mode", "Mode must be 'session' or 'jwt'.")

        user = authenticate(request, username=username, password=password)
        if not user:
            return _auth_error("not_authenticated", "Invalid username or password.", 401)
        if not user.is_active:
            return _auth_error("account_disabled", "This account is disabled.", 403)

        try:
            challenge = _issue_login_otp(user, login_mode)
        except TimeoutError as exc:
            return _auth_error("otp_resend_limited", str(exc), 429)
        except ValueError as exc:
            return _auth_error("phone_required", str(exc), 400)
        except RuntimeError:
            return _auth_error(
                "otp_delivery_failed",
                "We could not send your verification code. Please try again later.",
                503,
            )

        return Response({
            "authenticated": False,
            "otp_required": True,
            "challenge_id": challenge.pk,
            "destination": f"{challenge.phone[:4]}******{challenge.phone[-2:]}",
            "expires_in": OTP_TTL_SECONDS,
            "resend_after": OTP_RESEND_SECONDS,
            "mode": login_mode,
            "message": "A verification code has been sent to your registered mobile number.",
        }, status=200)


class LoginOtpVerifyView(APIView):
    permission_classes = [AllowAny]
    authentication_classes = []

    def post(self, request):
        challenge_id = request.data.get("challenge_id")
        code = str(request.data.get("code", "")).strip()

        if not challenge_id or len(code) != 6 or not code.isdigit():
            return _auth_error("invalid_otp", "Provide the challenge ID and six-digit code.")

        try:
            challenge = OtpChallenge.objects.select_related("user").get(
                pk=challenge_id, purpose="login"
            )
        except (OtpChallenge.DoesNotExist, ValueError, TypeError):
            return _auth_error("challenge_not_found", "The login challenge was not found.", 404)

        if challenge.status != "sent":
            return _auth_error("challenge_inactive", "This verification challenge is no longer active.", 400)
        if challenge.expires_at <= timezone.now():
            challenge.status = "expired"
            challenge.save(update_fields=["status"])
            return _auth_error("otp_expired", "The code has expired. Request a new one.", 410)
        if challenge.attempts_left <= 0:
            challenge.status = "locked"
            challenge.save(update_fields=["status"])
            return _auth_error("otp_locked", "Too many incorrect attempts. Request a new code.", 403)

        if not hmac.compare_digest(_otp_digest(code), challenge.code_hash):
            challenge.attempts_left -= 1
            if challenge.attempts_left == 0:
                challenge.status = "locked"
            challenge.save(update_fields=["attempts_left", "status"])
            return Response({
                "error": {
                    "code": "otp_wrong",
                    "message": "The verification code is incorrect.",
                    "fields": {},
                },
                "attempts_left": challenge.attempts_left,
            }, status=400)

        user = challenge.user
        if not user or not user.is_active:
            challenge.status = "invalid"
            challenge.save(update_fields=["status"])
            return _auth_error("account_unavailable", "This account is unavailable.", 403)

        challenge.status = "verified"
        challenge.verified_at = timezone.now()
        challenge.save(update_fields=["status", "verified_at"])

        if challenge.login_mode == "jwt":
            refresh = RefreshToken.for_user(user)
            return Response({
                "authenticated": True,
                "token_type": "Bearer",
                "access": str(refresh.access_token),
                "refresh": str(refresh),
                "user": build_user_profile(user),
            })

        login(request, user)
        return Response({
            "authenticated": True,
            "mode": "session",
            "user": build_user_profile(user),
            "message": "Login successful.",
        })


class LoginOtpResendView(APIView):
    permission_classes = [AllowAny]
    authentication_classes = []

    def post(self, request):
        challenge_id = request.data.get("challenge_id")
        try:
            old = OtpChallenge.objects.select_related("user").get(
                pk=challenge_id, purpose="login"
            )
        except (OtpChallenge.DoesNotExist, ValueError, TypeError):
            return _auth_error("challenge_not_found", "The login challenge was not found.", 404)

        if old.status not in ("sent", "expired", "locked", "delivery_failed"):
            return _auth_error("challenge_inactive", "This challenge cannot be resent.", 400)

        try:
            challenge = _issue_login_otp(old.user, old.login_mode)
        except TimeoutError as exc:
            return _auth_error("otp_resend_limited", str(exc), 429)
        except (ValueError, RuntimeError) as exc:
            return _auth_error("otp_delivery_failed", str(exc), 503)

        return Response({
            "otp_required": True,
            "challenge_id": challenge.pk,
            "destination": f"{challenge.phone[:4]}******{challenge.phone[-2:]}",
            "expires_in": OTP_TTL_SECONDS,
            "resend_after": OTP_RESEND_SECONDS,
            "message": "A new verification code has been sent.",
        })

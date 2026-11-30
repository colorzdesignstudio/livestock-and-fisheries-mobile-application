from django.contrib import admin
from django.urls import path, include

from rest_framework.permissions import AllowAny
from rest_framework_simplejwt.views import TokenRefreshView
from registry.auth_otp import LoginStartView, LoginOtpVerifyView, LoginOtpResendView

from drf_spectacular.views import (
    SpectacularAPIView,
    SpectacularSwaggerView,
    SpectacularRedocView,
)

from registry import views


class JwtLoginStartView(LoginStartView):
    mode_override = "jwt"


class SessionLoginStartView(LoginStartView):
    mode_override = "session"


class PublicTokenRefreshView(TokenRefreshView):
    permission_classes = [AllowAny]


urlpatterns = [
    path("admin/", admin.site.urls),

    # Session authentication
    path("api/auth/csrf/", views.csrf_token),
    path("api/auth/login/", SessionLoginStartView.as_view(), name="session-login"),

    # OTP verification and resend (used by both authentication modes).
    path("api/auth/otp/verify/", LoginOtpVerifyView.as_view(), name="auth-otp-verify"),
    path("api/auth/otp/resend/", LoginOtpResendView.as_view(), name="auth-otp-resend"),

    # JWT authentication: password verification starts OTP; token issued after OTP.
    path(
        "api/auth/token/",
        JwtLoginStartView.as_view(),
        name="token_obtain_pair"
    ),
    path(
        "api/auth/token/refresh/",
        PublicTokenRefreshView.as_view(),
        name="token_refresh"
    ),

    # Application API
    path("api/", include("registry.urls")),

    # API documentation
    path("api/schema/", SpectacularAPIView.as_view(), name="schema"),
    path(
        "api/docs/",
        SpectacularSwaggerView.as_view(url_name="schema"),
        name="swagger-ui"
    ),
    path(
        "api/redoc/",
        SpectacularRedocView.as_view(url_name="schema"),
        name="redoc"
    ),
]
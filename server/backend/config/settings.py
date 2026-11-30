
import os
from pathlib import Path

from dotenv import load_dotenv
from corsheaders.defaults import default_headers
from datetime import timedelta

# ============================================================
# BASE CONFIGURATION
# ============================================================

BASE_DIR = Path(__file__).resolve().parent.parent

load_dotenv(BASE_DIR.parent / ".env")


def env_bool(name, default=False):
    return os.getenv(name, str(default)).lower() in (
        "true", "1", "yes", "on"
    )


def env_list(name, default=""):
    return [
        item.strip()
        for item in os.getenv(name, default).split(",")
        if item.strip()
    ]


SECRET_KEY = os.getenv(
    "SECRET_KEY",
    "unsafe-local-development-key"
)

DEBUG = env_bool("DEBUG", True)

ALLOWED_HOSTS = list(dict.fromkeys([
    "127.0.0.1",
    "localhost",
    "172.20.112.1",
    "pastime-husband-enduring.ngrok-free.dev",
    *env_list("ALLOWED_HOSTS"),
]))

# ============================================================
# AUTHENTICATION MODE
# ============================================================

AUTH_MODE = os.getenv("AUTH_MODE", "session").lower()

if AUTH_MODE not in ("session", "jwt"):
    raise ValueError(
        "AUTH_MODE must be either 'session' or 'jwt'."
    )

if AUTH_MODE == "jwt":
    DEFAULT_AUTHENTICATION_CLASSES = [
        "rest_framework_simplejwt.authentication.JWTAuthentication",
    ]
else:
    DEFAULT_AUTHENTICATION_CLASSES = [
        "rest_framework.authentication.SessionAuthentication",
    ]

# ============================================================
# APPLICATIONS
# ============================================================

INSTALLED_APPS = [
    "django.contrib.admin",
    "django.contrib.auth",
    "django.contrib.contenttypes",
    "django.contrib.sessions",
    "django.contrib.messages",
    "django.contrib.staticfiles",

    "rest_framework",
    "django_filters",
    "corsheaders",
    "drf_spectacular",

    "registry",
]


# ============================================================
# MIDDLEWARE
# ============================================================

MIDDLEWARE = [
    "django.middleware.security.SecurityMiddleware",

    # CORS must come before CommonMiddleware.
    "corsheaders.middleware.CorsMiddleware",

    "django.contrib.sessions.middleware.SessionMiddleware",
    "django.middleware.common.CommonMiddleware",

    "django.middleware.csrf.CsrfViewMiddleware",
    "django.contrib.auth.middleware.AuthenticationMiddleware",

    "django.contrib.messages.middleware.MessageMiddleware",
    "django.middleware.clickjacking.XFrameOptionsMiddleware",
]


# ============================================================
# URL AND TEMPLATE CONFIGURATION
# ============================================================

ROOT_URLCONF = "config.urls"

TEMPLATES = [
    {
        "BACKEND": "django.template.backends.django.DjangoTemplates",
        "DIRS": [],
        "APP_DIRS": True,
        "OPTIONS": {
            "context_processors": [
                "django.template.context_processors.debug",
                "django.template.context_processors.request",
                "django.contrib.auth.context_processors.auth",
                "django.contrib.messages.context_processors.messages",
            ],
        },
    },
]

WSGI_APPLICATION = "config.wsgi.application"


# ============================================================
# DATABASE - POSTGRESQL
# ============================================================

DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": os.getenv(
            "DB_NAME",
            "farmer_registry_mock"
        ),
        "USER": os.getenv(
            "DB_USER",
            "postgres"
        ),
        "PASSWORD": os.getenv(
            "DB_PASSWORD",
            ""
        ),
        "HOST": os.getenv(
            "DB_HOST",
            "127.0.0.1"
        ),
        "PORT": os.getenv(
            "DB_PORT",
            "5432"
        ),
    }
}


# ============================================================
# PASSWORD VALIDATION
# ============================================================

AUTH_PASSWORD_VALIDATORS = []


# ============================================================
# LANGUAGE AND TIMEZONE
# ============================================================

LANGUAGE_CODE = "en-us"

TIME_ZONE = "Africa/Lusaka"

USE_I18N = True

USE_TZ = True


# ============================================================
# STATIC FILES
# ============================================================

STATIC_URL = "static/"

DEFAULT_AUTO_FIELD = "django.db.models.BigAutoField"


# ============================================================
# CORS CONFIGURATION - LOCAL + FLUTTERFLOW
# ============================================================

CORS_ALLOWED_ORIGINS = env_list(
    "CORS_ALLOWED_ORIGINS",
    (
        "http://172.20.112.1:8001,"
        "http://localhost:8001,"
        "http://127.0.0.1:8001,"
        "https://app.flutterflow.io,"
        "https://flutterflow.io,"
        "https://pastime-husband-enduring.ngrok-free.dev"
    )
)

CORS_ALLOW_CREDENTIALS = True

CORS_ALLOW_HEADERS = list(default_headers) + [
    "x-csrftoken",
    "ngrok-skip-browser-warning",
]

CORS_ALLOW_METHODS = [
    "DELETE",
    "GET",
    "OPTIONS",
    "PATCH",
    "POST",
    "PUT",
]


# ============================================================
# CSRF CONFIGURATION - LOCAL + FLUTTERFLOW
# ============================================================

CSRF_TRUSTED_ORIGINS = env_list(
    "CSRF_TRUSTED_ORIGINS",
    (
        "http://172.20.112.1:8001,"
        "http://localhost:8001,"
        "http://127.0.0.1:8001,"
        "https://app.flutterflow.io,"
        "https://flutterflow.io,"
        "https://pastime-husband-enduring.ngrok-free.dev"
    )
)

CSRF_COOKIE_NAME = "csrftoken"

CSRF_COOKIE_HTTPONLY = False

CSRF_COOKIE_SAMESITE = "None"

CSRF_COOKIE_SECURE = True

SESSION_COOKIE_NAME = "sessionid"

SESSION_COOKIE_HTTPONLY = True

SESSION_COOKIE_SAMESITE = "None"

SESSION_COOKIE_SECURE = True

# HTTPS tunnel requests are supported without forcing
# an additional Django HTTPS redirect.
SECURE_SSL_REDIRECT = False


# ============================================================
# DJANGO REST FRAMEWORK
# ============================================================

REST_FRAMEWORK = {
    "DEFAULT_AUTHENTICATION_CLASSES": DEFAULT_AUTHENTICATION_CLASSES,

    "DEFAULT_PERMISSION_CLASSES": [
        "rest_framework.permissions.IsAuthenticated",
    ],

    "DEFAULT_FILTER_BACKENDS": [
        "django_filters.rest_framework.DjangoFilterBackend",
        "rest_framework.filters.SearchFilter",
        "rest_framework.filters.OrderingFilter",
    ],

    "DEFAULT_SCHEMA_CLASS": "drf_spectacular.openapi.AutoSchema",

    "DEFAULT_PAGINATION_CLASS": "registry.pagination.ContractPagination",

    "PAGE_SIZE": 100,
}


# ============================================================
# JSON WEB TOKEN CONFIGURATION
# ============================================================

from datetime import timedelta

SIMPLE_JWT = {
    "ACCESS_TOKEN_LIFETIME": timedelta(minutes=60),
    "REFRESH_TOKEN_LIFETIME": timedelta(days=1),
    "ROTATE_REFRESH_TOKENS": False,
    "AUTH_HEADER_TYPES": ("Bearer",),
}

# ============================================================
# SWAGGER / OPENAPI
# ============================================================

SPECTACULAR_SETTINGS = {
    "TITLE": "Farmer Registry API",

    "DESCRIPTION": (
        "Local mock of Farmer Registry API Contract v0.7. "
        "Pending and draft routes are labelled."
    ),

    "VERSION": "0.7.0-mock",

    "SERVE_INCLUDE_SCHEMA": False,

    "COMPONENT_SPLIT_REQUEST": True,
}


# OTP login uses Django's cache for resend throttling. Configure a shared
# Redis cache in multi-worker production deployments.
CACHES = {
    "default": {
        "BACKEND": os.getenv(
            "CACHE_BACKEND",
            "django.core.cache.backends.locmem.LocMemCache",
        ),
        "LOCATION": os.getenv("CACHE_LOCATION", "farmer-registry"),
    }
}

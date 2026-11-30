# Farmer Registry Mock Backend

Local Django + PostgreSQL implementation scaffold for Farmer Registry API Contract v0.7.

## What is included
- Django REST Framework backend and Swagger/OpenAPI UI.
- PostgreSQL configuration through `.env`.
- Django session authentication + CSRF for browser/web clients.
- Farmer, farm, livestock, consent, status history, duplicate, officer/role/assignment,
  reference, geography, audit and sync data models.
- CSV import command for the six supplied source files.
- Contract-shaped API routes under `/api/farmers/`.
- Local test data command and API examples.

## Important contract boundary
The v0.7 document labels device sign-in as pending (501 `auth_pending`), `/geo/my-area/`
as proposed/pending, and parts of geography/reference lists as awaiting owner decisions.
Some advanced v0.7 routes are exposed as explicit local simulation placeholders. They are
not a claim that the upstream production service has implemented or approved them.
Certification actions, correction requests, device registration/revocation and final
geography semantics are outside or pending in the supplied contract.

## Requirements
- Python 3.11+ recommended
- PostgreSQL 14+
- Windows PowerShell, macOS or Linux

## Setup (PowerShell)
```powershell
cd farmer-registry-mock
py -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r backend/requirements.txt
Copy-Item .env.example .env
```

Create the PostgreSQL database:
```sql
CREATE DATABASE farmer_registry_mock;
```

Set `DB_USER`, `DB_PASSWORD` and other values in `.env`. Then:
```powershell
cd backend
python manage.py makemigrations registry
python manage.py migrate
python manage.py createsuperuser
python manage.py import_farmer_registry_data
python manage.py seed_local_demo
python manage.py runserver 0.0.0.0:8000
```

The first `makemigrations` generates the initial migration from the included models.
Commit the generated `registry/migrations/0001_initial.py` to source control. This is
intentional because migrations must be generated against the exact Django version installed.

## URLs
- API root: http://127.0.0.1:8000/api/farmers/
- Swagger UI: http://127.0.0.1:8000/api/docs/
- ReDoc: http://127.0.0.1:8000/api/redoc/
- Django admin: http://127.0.0.1:8000/admin/

## Contract conventions
- JSON, snake_case, trailing slash paths.
- UUID identifiers for farmers and farms.
- Pagination: `?page=1&page_size=100` (maximum 500).
- Error envelope: `{"error":{"code":"...","message":"...","fields":{}}}`.
- PATCH/action writes require `updated_at` in the body or `If-Match`; otherwise 428.
- Session cookie + CSRF is the web auth model. Login via Django's session login endpoint
  `/api/auth/login/`; obtain CSRF token from `/api/auth/csrf/`.

## Import details
The importer preserves source CSVs in `data/`, stores codes as strings, imports geography
parents before children, and is safe to rerun (updates rows by source code/ID).
Farmer CSV records are imported as draft sample farmers; no invented date of birth,
GPS, livestock or consent is created. Such records are deliberately not submission-ready.

## Local-only safety
This is a development mock. Do not load real personal data into an exposed server.
Use synthetic data, keep `DEBUG=True` local only, and do not expose Django admin or this
mock API to the public internet.

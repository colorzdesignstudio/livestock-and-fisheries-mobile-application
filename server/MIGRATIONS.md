# Database migrations

The model definitions are included. Because this generated package has not been executed
against a locally installed Django runtime in this environment, the framework-generated
initial migration is not fabricated. Generate the real migration using the pinned-compatible
Django dependency on your machine:

```bash
cd backend
python manage.py makemigrations registry
python manage.py migrate
```

This creates `registry/migrations/0001_initial.py` from the actual models and installed
Django version. Commit that file and use `python manage.py makemigrations --check --dry-run`
to ensure model state and migrations remain aligned.

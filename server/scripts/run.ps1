$ErrorActionPreference = "Stop"
& .\.venv\Scripts\Activate.ps1
Set-Location backend
python manage.py runserver 0.0.0.0:8000

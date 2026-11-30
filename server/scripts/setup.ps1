$ErrorActionPreference = "Stop"
py -m venv .venv
& .\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r backend/requirements.txt
if (!(Test-Path .env)) { Copy-Item .env.example .env }
docker compose up -d db
Push-Location backend
python manage.py makemigrations registry
python manage.py migrate
python manage.py import_farmer_registry_data
python manage.py seed_local_demo
Pop-Location
Write-Host "Setup complete. Start with: cd backend; python manage.py runserver 0.0.0.0:8000"

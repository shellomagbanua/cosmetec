# Cosmitec — Cosmetic E-Commerce & Allergy Tracking System

This is a Django-based full-stack application scaffold for a cosmetic e-commerce store with allergy tracking. It uses Django templates for server-side rendering and MySQL (XAMPP) as the database.

Quick start (Windows + PowerShell):

1. Create & activate a Python virtualenv and install dependencies

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

2. Update database settings in `cosmitec_project/settings.py` to match your XAMPP MySQL credentials (default below uses root with no password).

3. Make migrations and runserver

```powershell
python manage.py makemigrations
python manage.py migrate
python manage.py runserver
```

4. Open http://127.0.0.1:8000/ to see the login page.

Notes:
- This scaffold implements core models, views, role-based access, and templates per the provided SQL schema. It is intended as a solid starting point for further production hardening.

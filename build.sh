#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r requirements.txt

pwd
ls -la
ls -la static core/static 2>/dev/null || true
python manage.py findstatic assets/css/main.css --verbosity 2 || true

python manage.py collectstatic --no-input
python manage.py migrate
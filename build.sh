#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r requirements.txt

pwd
ls -la
ls -la static core/static 2>/dev/null || true
python manage.py findstatic assets/css/main.css --verbosity 2 || true

python manage.py collectstatic --clear --noinput --verbosity 2
ls -la /opt/render/project/src/staticfiles/assets/css

python manage.py migrate
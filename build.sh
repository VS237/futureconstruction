#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r requirements.txt

pwd
ls -la
ls -la static core/static 2>/dev/null || true
python manage.py findstatic assets/css/main.css --verbosity 2 || true

python manage.py collectstatic --no-input

python manage.py collectstatic --clear --noinput --verbosity 2
python manage.py shell -c "from django.conf import settings; print('STATIC_ROOT:', settings.STATIC_ROOT); print('STATICFILES_DIRS:', settings.STATICFILES_DIRS); print('STORAGES:', settings.STORAGES)"
ls -la /opt/render/project/src/staticfiles

python manage.py migrate
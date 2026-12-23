#!/usr/bin/env bash
set -o errexit

pip install --upgrade pip
pip install -r requirements.txt

python manage.py shell -c "from django.conf import settings; print('FINDERS:', settings.STATICFILES_FINDERS); print('STORAGES:', settings.STORAGES); print('STATIC_ROOT:', settings.STATIC_ROOT)"
python manage.py collectstatic --clear --noinput --verbosity 2
ls -la staticfiles || true


python manage.py migrate
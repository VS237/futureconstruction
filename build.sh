#!/usr/bin/env bash
set -o errexit

echo "PWD: $(pwd)"
pip install --upgrade pip
pip install -r requirements.txt

python manage.py collectstatic --clear --noinput --verbosity 2
python -c "import django, os; os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings'); django.setup(); from django.conf import settings; print('STATIC_ROOT:', settings.STATIC_ROOT)"
ls -la staticfiles/assets/css || true

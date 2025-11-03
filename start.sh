#!/bin/bash


# Django DB 마이그레이션 수행
echo "Applying Django migrations..."
python3 manage.py migrate --noinput

# Django runserver 실행 (백그라운드)
echo "Starting Django development server..."
python3 manage.py runserver 0.0.0.0:8000 &

# Apache 포그라운드 실행 (컨테이너 유지)
echo "Starting Apache in foreground..."
exec apachectl -D FOREGROUND


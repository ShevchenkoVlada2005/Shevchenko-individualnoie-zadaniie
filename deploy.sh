#!/bin/bash

echo "========================================="
echo "🛡️ Контейнер безопасности — Шевченко В.Е."
echo "📋 Вариант №164: защита от каскадных отказов"
echo "========================================="

echo "📦 Установка зависимостей..."
pip install -r requirements.txt

echo "🔄 Выполнение миграций..."
python manage.py migrate

echo "🚀 Запуск контейнера..."
python manage.py runsslserver --certificate cert.pem --key key.pem 0.0.0.0:8000
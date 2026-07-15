#!/bin/bash
set -e

echo ">> Setting up environment..."

# لو عندك virtualenv اسمه venv وعايز تفعّله، شيل الكومنت من السطرين دول
# source venv/bin/activate

echo ">> Installing dependencies..."
pip install --no-cache-dir -r requirements.txt

echo ">> Starting the API server..."
# PORT ممكن تتحدد كـ environment variable، ولو مش موجودة هتبقى 8000 افتراضيًا
export PORT="${PORT:-8000}"

uvicorn main:app --host 0.0.0.0 --port "$PORT" --workers 1

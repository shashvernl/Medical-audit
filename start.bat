@echo off
REM ============================================
REM  Medical Audit / Quality Checker - запуск
REM  Порты фиксированы:
REM    Laravel (портал)   -> http://127.0.0.1:8000
REM    FastAPI (анализ)   -> http://127.0.0.1:8001
REM ============================================

echo Starting Python analysis engine on port 8001...
pushd backend-python
start "quality-checker-python" python app.py
popd

echo Starting Laravel portal on port 8000...
pushd backend-laravel\backend-laravel
php artisan serve --host=127.0.0.1 --port=8000

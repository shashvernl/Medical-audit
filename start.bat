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

pushd backend-laravel\backend-laravel

if not exist vendor (
    echo Installing PHP dependencies ^(composer install^)...
    composer install --no-interaction
    if errorlevel 1 (
        echo ERROR: composer install failed. Make sure Composer is installed: https://getcomposer.org/download/
        popd
        pause
        exit /b 1
    )
)

if not exist .env (
    echo Creating .env from .env.example...
    copy .env.example .env >nul
    php artisan key:generate
)

echo Starting Laravel portal on port 8000...
php artisan serve --host=127.0.0.1 --port=8000

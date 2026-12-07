# Medical Audit / Quality Checker

Двухсервисная система проверки качества выписных эпикризов.

## Порты (зафиксированы, не менять местами)

| Сервис                | Порт  | Как запускать                          |
|-----------------------|-------|----------------------------------------|
| Laravel (портал)      | 8000  | `php artisan serve --port=8000`        |
| FastAPI (движок)      | 8001  | `python app.py` (env `PYTHON_PORT`)    |
| Ollama (Docker)       | 11434 | `docker-compose up -d`                 |

Laravel обращается к Python через `PYTHON_API_URL` в `.env`
(по умолчанию `http://127.0.0.1:8001`, см. `config/services.php`).

## Хранение данных

Единственный источник правды — база Laravel (таблица `episodes`: файл,
диагноз, факты, результаты проверки). Python-движок **stateless**: он только
анализирует PDF и возвращает JSON, ничего не сохраняя (SQLite `quality_checker.db`
упразднён). Правила берутся из JSON-файлов в `backend-python/` (`rules.json`
и `rules_<МКБ>.json`).

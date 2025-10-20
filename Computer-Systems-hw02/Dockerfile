# ==== build image ====
FROM python:3.11-slim

# Не писати .pyc та буферизований вивід
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Системні пакети, потрібні для psycopg2 (libpq)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential gcc libpq-dev curl && \
    rm -rf /var/lib/apt/lists/*

# Робоча директорія
WORKDIR /app

# Якщо в репозиторії є requirements.txt — встановлюємо залежності
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Скопіювати увесь код
COPY . /app

# Порт FastAPI
EXPOSE 8000

# Запуск FastAPI (як правило, головний файл називається main.py і всередині є app)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]

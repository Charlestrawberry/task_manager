# Use official lightweight Python image
FROM python:3.12-slim

# Prevents Python from writing .pyc files & forces output flushing
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /app

# Install system dependencies (important for psycopg2, mysqlclient, etc.)
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    pkg-config \
    default-libmysqlclient-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt . /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copy project files
COPY . .

# Expose port 8000 for Django
EXPOSE 8000

# Default command (can be overridden in docker-compose)
# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

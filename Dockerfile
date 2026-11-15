FROM python:3.11-slim

# Avoid writing .pyc files and enable unbuffered output
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install minimal system dependencies for image/document processing & video mastering
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libmagic1 \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Install python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . .

# Ensure storage directories exist and grant full permissions for Hugging Face non-root user (UID 1000)
RUN mkdir -p storage/uploads storage/hosted && chmod -R 777 /app storage

# Default port: 7860 for Hugging Face Spaces, dynamically overridden by $PORT on Render/Cloud
ENV PORT=7860
EXPOSE 7860

# Launch server binding to $PORT dynamically
CMD ["sh", "-c", "uvicorn app:app --host 0.0.0.0 --port ${PORT:-7860}"]

FROM python:3.11-slim

# Live logs, no .pyc files. Hugging Face Spaces routes traffic to port 7860.
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PORT=7860

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 7860

# Liveness probe via the built-in /health endpoint (no curl needed).
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD python -c "import os,urllib.request; urllib.request.urlopen(f'http://127.0.0.1:{os.environ.get(\"PORT\",7860)}/health', timeout=4)" || exit 1

CMD ["python", "main.py"]

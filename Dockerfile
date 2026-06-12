FROM cloakhq/cloakbrowser:latest

WORKDIR /app

ENV PYTHONUNBUFFERED=1

RUN python -m pip install --no-cache-dir --upgrade pip \
    && python -m pip install --no-cache-dir "Flask>=3.0,<4" "gunicorn>=23,<24" \
    && python - <<'PY'
from cloakbrowser import launch
print("cloakbrowser import ok")
PY

COPY . .

EXPOSE 10000

CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:${PORT:-10000} --workers 1 --threads 4 --timeout 300 server:app"]

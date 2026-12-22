FROM python:3.12-slim AS builder
WORKDIR /app 
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/khaled -r requirements.txt

FROM python:3.12-slim 
WORKDIR /app 
COPY --from=builder /khaled /usr/local

RUN useradd --create-home appuser
COPY --chown=appuser:appuser app.py .
USER appuser

EXPOSE 5000
CMD ["python","app.py"]
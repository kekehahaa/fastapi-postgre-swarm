FROM python:3.9-alpine AS builder

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

FROM python:3.9-alpine

WORKDIR /app

COPY --from=builder /root/.local /root/.local
COPY app.py app.py

ENV PATH=/root/.local/bin:$PATH

EXPOSE 8000

CMD ["python", "app.py"]
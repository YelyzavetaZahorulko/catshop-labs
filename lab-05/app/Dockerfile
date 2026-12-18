FROM python:3.12-slim AS builder

WORKDIR /build

RUN python -m venv /opt/venv

ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt


FROM python:3.12-slim AS runtime

ENV PATH="/opt/venv/bin:$PATH"
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PORT=8080

WORKDIR /app

RUN groupadd --system app && \
    useradd --system --gid app app

COPY --from=builder /opt/venv /opt/venv

COPY app.py ./

# Last, because it changes on every commit
ARG GIT_SHA=unknown
ENV GIT_SHA=$GIT_SHA

USER app

EXPOSE 8080

CMD ["python", "app.py"]

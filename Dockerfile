FROM python:3.12-slim

WORKDIR /workspace

ENV PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN pip install --upgrade pip \
    && pip install -r requirements-test-3_12.txt \
    && pip install -e .

RUN pytest -s --tb=native --disable-pytest-warnings \
    static_frame/test/unit \
    static_frame/test/typing \
    static_frame/test/unit_forward \
    static_frame/test/integration \
    static_frame/test/property \
    --ignore=static_frame/test/integration/test_large_file.py \
    --cov=static_frame \
    --cov-report=xml
FROM python:3.12-slim

WORKDIR /app

RUN pip install --upgrade pip

RUN pip install uv

COPY requirements.txt .

RUN uv add -r requirements.txt

ENV UV_LINK_MODE=copy

COPY . .

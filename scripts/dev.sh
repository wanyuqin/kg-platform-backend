#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKEND_PORT="${BACKEND_PORT:-8000}"
START_DOCKER="${START_DOCKER:-1}"
RUN_MIGRATIONS="${RUN_MIGRATIONS:-1}"
KG_DEV_LOGIN_ENABLED="${KG_DEV_LOGIN_ENABLED:-1}"

cd "${ROOT_DIR}"
[[ -f openviking/ov.conf ]] || cp openviking/ov.conf.example openviking/ov.conf
[[ -f .env ]] || cp .env.example .env

if [[ "${START_DOCKER}" != "0" ]]; then
  docker compose -f docker-compose.dev.yml up -d
fi

uv sync
if [[ "${RUN_MIGRATIONS}" != "0" ]]; then
  uv run alembic upgrade head
fi

KG_DEV_LOGIN_ENABLED="${KG_DEV_LOGIN_ENABLED}" uv run uvicorn app.main:app --reload --port "${BACKEND_PORT}"

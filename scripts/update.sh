#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -f .env ]]; then
  echo "Missing .env." >&2
  exit 1
fi

./scripts/backup-config.sh
docker compose config --quiet
docker compose pull
docker compose up -d --remove-orphans
docker compose ps

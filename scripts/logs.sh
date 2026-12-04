#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

SERVICE="${1:-}"
if [[ -n "$SERVICE" ]]; then
  docker compose logs --tail=300 --timestamps --follow "$SERVICE"
else
  docker compose logs --tail=200 --timestamps --follow
fi

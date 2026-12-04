#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

docker compose ps
echo
docker compose top
echo
df -h /volume1
echo
docker compose exec jellyfin sh -lc 'ls -l /dev/dri; vainfo --display drm --device /dev/dri/renderD128 2>&1 | sed -n "1,35p"' 2>/dev/null || true

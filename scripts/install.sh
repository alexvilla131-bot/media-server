#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -f .env ]]; then
  echo "Missing .env. Copy .env.example to .env and review it first." >&2
  exit 1
fi

source .env

sudo mkdir -p \
  "${DOCKER_ROOT:-/volume1/docker}"/{jellyfin,jellyseerr,radarr,sonarr,prowlarr,bazarr} \
  "${MEDIA_ROOT:-/volume1/media}"/{movies,series,anime} \
  "${DOWNLOADS_ROOT:-/volume1/downloads}"/{movies,series,anime}

sudo chown -R "$PUID:${PGID:-10}" \
  "${DOCKER_ROOT:-/volume1/docker}"/{jellyfin,jellyseerr,radarr,sonarr,prowlarr,bazarr} \
  "${MEDIA_ROOT:-/volume1/media}" \
  "${DOWNLOADS_ROOT:-/volume1/downloads}"

docker compose config --quiet
docker compose pull
docker compose up -d --remove-orphans
docker compose ps

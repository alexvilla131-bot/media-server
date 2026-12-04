#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -f .env ]]; then
  echo "Missing .env." >&2
  exit 1
fi

source .env
BACKUP_ROOT="${BACKUP_ROOT:-/volume1/backups/media-server}"
STAMP="$(date +%Y%m%d-%H%M%S)"
DEST="$BACKUP_ROOT/$STAMP"

sudo mkdir -p "$DEST"
sudo cp docker-compose.yml "$DEST/"
sudo cp .env "$DEST/"
sudo chmod 600 "$DEST/.env"

sudo tar -C "${DOCKER_ROOT:-/volume1/docker}" \
  -czf "$DEST/configurations.tar.gz" \
  jellyfin jellyseerr radarr sonarr prowlarr bazarr

echo "Backup created: $DEST"

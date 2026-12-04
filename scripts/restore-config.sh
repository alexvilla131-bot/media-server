#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /volume1/backups/media-server/YYYYMMDD-HHMMSS" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP="$1"
cd "$ROOT"

if [[ ! -d "$BACKUP" || ! -f "$BACKUP/configurations.tar.gz" ]]; then
  echo "Invalid backup directory: $BACKUP" >&2
  exit 1
fi

read -r -p "Restore service configurations? Media files will not be changed. [yes/NO] " ANSWER
if [[ "$ANSWER" != "yes" ]]; then
  echo "Cancelled."
  exit 0
fi

source "$BACKUP/.env"
sudo tar -C "${DOCKER_ROOT:-/volume1/docker}" -xzf "$BACKUP/configurations.tar.gz"
cp "$BACKUP/docker-compose.yml" "$ROOT/docker-compose.yml"
cp "$BACKUP/.env" "$ROOT/.env"
chmod 600 "$ROOT/.env"

docker compose config --quiet
docker compose up -d --remove-orphans

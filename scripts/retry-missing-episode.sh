#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

SONARR_URL="${SONARR_URL:-http://192.168.1.182:8989}"
PROWLARR_URL="${PROWLARR_URL:-http://192.168.1.182:9696}"
PROWLARR_API_KEY="${PROWLARR_API_KEY:-}"
SONARR_API_KEY="${SONARR_API_KEY:-}"
DRY_RUN="${DRY_RUN:-false}"

if [[ -z "$SONARR_API_KEY" ]]; then
  SONARR_CONFIG="${SONARR_CONFIG:-/volume1/docker/sonarr/config.xml}"
  SONARR_API_KEY="$(sed -n 's:.*<ApiKey>\([^<]*\)</ApiKey>.*:\1:p' "$SONARR_CONFIG")"
fi

if [[ -z "$PROWLARR_API_KEY" ]]; then
  PROWLARR_CONFIG="${PROWLARR_CONFIG:-/volume1/docker/prowlarr/config.xml}"
  PROWLARR_API_KEY="$(sed -n 's:.*<ApiKey>\([^<]*\)</ApiKey>.*:\1:p' "$PROWLARR_CONFIG")"
fi

if [[ -z "$SONARR_API_KEY" || -z "$PROWLARR_API_KEY" ]]; then
  echo "Unable to read Sonarr or Prowlarr API key." >&2
  exit 1
fi

indexer_available() {
  local indexer_id="$1"
  curl --fail --silent --show-error --max-time 10 \
    -H "X-Api-Key: $PROWLARR_API_KEY" \
    "$PROWLARR_URL/$indexer_id/api?t=caps" >/dev/null 2>&1
}

available=0
indexer_ids="$(curl --fail --silent --show-error --max-time 10 \
  -H "X-Api-Key: $PROWLARR_API_KEY" \
  "$PROWLARR_URL/api/v1/indexer" | jq -r '.[] | select(.enable == true) | .id')"

while IFS= read -r indexer_id; do
  [[ -z "$indexer_id" ]] && continue
  if indexer_available "$indexer_id"; then
    available=$((available + 1))
  fi
done <<< "$indexer_ids"

if (( available == 0 )); then
  echo "Skipped: no Prowlarr indexers are currently available."
  exit 0
fi

missing="$({ curl --fail --silent --show-error --max-time 20 \
  -H "X-Api-Key: $SONARR_API_KEY" \
  "$SONARR_URL/api/v3/wanted/missing?page=1&pageSize=1&sortKey=airDateUtc&sortDirection=ascending&monitored=true"; })"

episode_id="$(printf '%s' "$missing" | jq -r '.records[0].id // empty')"
series_id="$(printf '%s' "$missing" | jq -r '.records[0].seriesId // empty')"
season="$(printf '%s' "$missing" | jq -r '.records[0].seasonNumber // ""')"
episode="$(printf '%s' "$missing" | jq -r '.records[0].episodeNumber // ""')"

if [[ -z "$episode_id" || -z "$series_id" ]]; then
  echo "Skipped: no monitored missing episodes."
  exit 0
fi

title="$(curl --fail --silent --show-error --max-time 10 \
  -H "X-Api-Key: $SONARR_API_KEY" \
  "$SONARR_URL/api/v3/series/$series_id" | jq -r '.title // empty')"

printf 'Retry target: %s S%02dE%02d (episodeId=%s, availableIndexers=%s)\n' \
  "$title" "$season" "$episode" "$episode_id" "$available"

if [[ "$DRY_RUN" == "true" ]]; then
  echo "Dry run: search not started."
  exit 0
fi

payload="$(jq -nc --arg id "$episode_id" '{name:"EpisodeSearch",episodeIds:[($id|tonumber)]}')"
curl --fail --silent --show-error --max-time 30 \
  -X POST \
  -H "X-Api-Key: $SONARR_API_KEY" \
  -H 'Content-Type: application/json' \
  --data "$payload" \
  "$SONARR_URL/api/v3/command" | jq '{id,name,status,trigger}'

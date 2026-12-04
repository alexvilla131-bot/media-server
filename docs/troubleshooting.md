# Troubleshooting

## Docker permission denied

Reconnect SSH after adding the account to `docker`, `render` and `video`.
Verify:

```bash
id
docker ps
```

## Render device denied

```bash
getent group render
ls -l /dev/dri/renderD128
```

Update `RENDER_GID` in `.env` to the host GID, then recreate:

```bash
docker compose up -d --force-recreate jellyfin
```

## Jellyfin reports no VA-API

Verify inside the container:

```bash
docker compose exec jellyfin ls -l /dev/dri
docker compose exec jellyfin vainfo --display drm --device /dev/dri/renderD128
```

Then inspect dashboard logs and the playback statistics. Hardware selection alone
is insufficient; the active playback mode must show hardware decode/encode.

## Permission denied in media folders

Do not run a recursive `chmod 777`. Check ownership and UID/GID:

```bash
ls -ln /volume1/media
ls -ln /volume1/downloads
id
```

Align PUID/PGID and ownership conservatively.

## A container cannot resolve another service

```bash
docker compose ps
docker compose exec radarr getent hosts prowlarr
docker network inspect media-server_media
```

# Media Server

Reproducible Docker configuration for an UGREEN NASync DXP2800 running UGOS Pro.

The stack contains Jellyfin, Jellyseerr, Radarr, Sonarr, Prowlarr and Bazarr. It is
designed for local LAN use, with remote access left disabled until separately validated.

## Quick start

Run only after the installation phase has been approved.

```bash
cp .env.example .env
chmod 600 .env
./scripts/install.sh
```

## Services

| Service | LAN port | Purpose |
|---|---:|---|
| Jellyfin | 8096 | Media server |
| Jellyseerr | 5055 | Requests |
| Radarr | 7878 | Movies |
| Sonarr | 8989 | Series and anime |
| Prowlarr | 9696 | Authorized indexers |
| Bazarr | 6767 | Subtitles |

## Safety rules

- Never commit `.env`, API keys, cookies or personal URLs.
- Do not expose administration ports to the internet.
- Do not use unauthorized indexers or sources.
- Do not delete Docker volumes or media directories.
- Preserve both the Docker configuration and `/volume1/media`.

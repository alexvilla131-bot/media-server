# Architecture

```text
Internet
  |
  | blocked by default
  v
UGOS firewall
  |
  +-- LAN:8096  Jellyfin
  +-- LAN:5055  Jellyseerr
  +-- LAN:7878  Radarr
  +-- LAN:8989  Sonarr
  +-- LAN:9696  Prowlarr
  +-- LAN:6767  Bazarr

Prowlarr --> Radarr --> downloads --> media/movies
Prowlarr --> Sonarr --> downloads --> media/series
                                  --> media/anime
Bazarr --> Radarr/Sonarr --> media
qBittorrent --> downloads --> Radarr/Sonarr --> media
Jellyseerr --> Radarr/Sonarr --> Jellyfin
Jellyfin --> /media
Jellyfin --> /dev/dri/renderD128
```

## Data paths

```text
/volume1/docker/<service>       container configuration
/volume1/media/movies           movie library
/volume1/media/series           series library
/volume1/media/anime            anime library
/volume1/downloads/movies       pending movie downloads
/volume1/downloads/series       pending series downloads
/volume1/downloads/anime        pending anime downloads
```

The container paths remain stable:

```text
/data/media/movies
/data/media/series
/data/media/anime
/data/downloads/movies
/data/downloads/series
/data/downloads/anime
```

## Network

All services share the isolated Docker `media` bridge. UGOS publishes only the
declared host ports. Administration ports must remain absent from router port
forwarding rules.

## Permissions

The audited account is UID `1000` and GID `10` (`admin`). The Arr containers use
`PUID=1000` and `PGID=10`. Jellyfin uses the host `render` GID `105` and `video`
GID `44` through Compose `group_add`.

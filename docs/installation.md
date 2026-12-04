# Installation

Installation is intentionally staged. No file in this repository starts a container.

## Before installation

1. Reconnect the SSH session or start a new one.
2. Confirm Docker and Compose are available.
3. Confirm `/dev/dri/renderD128` is accessible.
4. Confirm `/volume1` has sufficient free space.
5. Create a repository clone outside media directories.
6. Review every `.env.example` value.

## Create local environment

```bash
cd /path/to/media-server
cp .env.example .env
chmod 600 .env
nano .env
```

Do not publish `.env`.

## Create directories

The installation script creates only configuration, media and download directories.
It does not delete volumes or files.

```bash
./scripts/install.sh
```

The script:

1. requires `.env`;
2. creates service directories;
3. validates Compose;
4. pulls pinned images;
5. starts services progressively;
6. prints container status.

## Post-install verification

Run:

```bash
./scripts/healthcheck.sh
```

Open only the local Jellyfin port from a trusted device. Verify:

- `/dev/dri` exists inside the container;
- the Jellyfin dashboard detects VA-API or QSV;
- direct plays work;
- a forced H.264 transcode uses hardware;
- two sessions remain stable.

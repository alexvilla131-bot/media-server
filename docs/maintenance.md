# Maintenance

## Update

The update script creates a configuration backup before pulling and recreating.

```bash
./scripts/update.sh
```

Pinned image tags are reviewed, not blindly changed to `latest`.

## Health

```bash
./scripts/healthcheck.sh
df -h /volume1
```

## Logs

```bash
./scripts/logs.sh
./scripts/logs.sh jellyfin
```

## Backup

Backups include Compose files and service configurations, but not media:

```bash
./scripts/backup-config.sh
```

## Restore

Restore requires an explicit confirmation and never deletes media:

```bash
./scripts/restore-config.sh /volume1/backups/media-server/YYYYMMDD-HHMMSS
```

Before restoration, verify the backup belongs to this NAS and contains no
unexpected personal or secret data.

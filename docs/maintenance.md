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

## Missing Episode Retry

Sonarr's RSS sync runs continuously, but old missing episodes are not necessarily
searched again after an indexer cooldown. The retry script selects one monitored
missing episode at a time and skips the run while all Prowlarr indexers are
unavailable.

Dry run:

```bash
DRY_RUN=true ./scripts/retry-missing-episode.sh
```

Recommended schedule: once per hour. This avoids exhausting Prowlarr query limits
because one episode can generate several alternate-title searches.

Example cron entry for the NAS user:

```cron
0 * * * * cd /volume1/docker/media-server && ./scripts/retry-missing-episode.sh >> /volume1/docker/media-server/logs/retry-missing-episode.log 2>&1
```

Create the log directory once with `mkdir -p /volume1/docker/media-server/logs`.
On systems that restrict the user crontab spool, install the entry through DSM
Task Scheduler or an administrator-managed root crontab.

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

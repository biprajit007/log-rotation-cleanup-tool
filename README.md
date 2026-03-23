# Log Rotation & Cleanup Tool

Archives old logs, truncates originals, and deletes stale archives based on retention settings.

## Features
- Custom retention windows
- Compression to `.gz`
- Dry-run safety mode
- Cron-friendly execution

## Usage
```bash
DRY_RUN=true ./log_cleanup.sh /var/log/myapp ./archive
```

## Disclaimer
When dry-run is disabled, files are modified and old archives may be removed.

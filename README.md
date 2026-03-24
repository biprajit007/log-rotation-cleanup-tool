# log-rotation-cleanup-tool

A Bash script that compresses old .log files into an archive directory, truncates the originals, and deletes archived .gz files past a retention threshold.

## Key features

- Separate retention for rotation and archive deletion
- Dry-run mode enabled by default
- Creates archive directory automatically

## Project structure

- `log_cleanup.sh` — Rotation and cleanup logic

## Requirements

- Bash
- find
- gzip
- truncate

## Setup

```bash
git clone https://github.com/biprajit007/log-rotation-cleanup-tool.git
cd log-rotation-cleanup-tool
chmod +x log_cleanup.sh
```

## Usage

### Preview actions

```bash
DRY_RUN=true ./log_cleanup.sh ./sample-logs ./archive
```

### Apply rotation

```bash
DRY_RUN=false RETENTION_DAYS=7 DELETE_AFTER_DAYS=30 ./log_cleanup.sh /var/log/myapp ./archive
```

## Safety notes

- With DRY_RUN=false the script truncates source logs and deletes old archives. Test on sample data first.

## Limitations / next improvements

- Processes only *.log files
- Uses shell eval inside the action helper
- No locking or coordination with running log writers

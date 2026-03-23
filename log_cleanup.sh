#!/usr/bin/env bash
set -euo pipefail
TARGET_DIR="${1:-./sample-logs}"
ARCHIVE_DIR="${2:-./archive}"
RETENTION_DAYS="${RETENTION_DAYS:-7}"
DELETE_AFTER_DAYS="${DELETE_AFTER_DAYS:-30}"
DRY_RUN="${DRY_RUN:-true}"
mkdir -p "$ARCHIVE_DIR"
action(){ if [[ "$DRY_RUN" == "true" ]]; then echo "DRY RUN: $*"; else eval "$@"; fi }
find "$TARGET_DIR" -type f -name '*.log' -mtime +"$RETENTION_DAYS" | while read -r file; do
  gz="$ARCHIVE_DIR/$(basename "$file").$(date +%F).gz"
  action "gzip -c '$file' > '$gz'"
  action "truncate -s 0 '$file'"
done
find "$ARCHIVE_DIR" -type f -name '*.gz' -mtime +"$DELETE_AFTER_DAYS" | while read -r file; do
  action "rm -f '$file'"
done

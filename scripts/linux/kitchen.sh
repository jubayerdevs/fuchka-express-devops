#!/usr/bin/env bash
set -euo pipefail
echo 'Linux kitchen'; whoami && hostname && date
find /tmp -maxdepth 1 -type f -mtime +7 -print -delete
LOG_DIR="${APP_LOG_DIR:-/var/log/fuchka-express}"
if [[ -d "$LOG_DIR" && -w "$LOG_DIR" ]]; then echo "Log directory available: $LOG_DIR; configure logrotate for rotation."; else echo "No writable app log directory: $LOG_DIR (rotation skipped)."; fi
echo 'Linux kitchen complete.'

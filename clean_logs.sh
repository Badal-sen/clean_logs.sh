#!/bin/bash

set -euo pipefail

# Description: Delete log files older than 30 days

# Setup
DIR="/var/log/app"
LOG="/tmp/cleanup.log"

echo "Cleanup started at $(date)" >> "$LOG"

# Validate
if [[ ! -d "$DIR" ]]; then
  echo "Directory not found: $DIR" >> "$LOG"
  exit 1
fi

# Process
find "$DIR" -name "*.log" -mtime +30 >> "$LOG"

find "$DIR" -name "*.log" -mtime +30 -delete

# Log success
echo "Old log files deleted successfully at $(date)" >> "$LOG"

# Exit
exit 0
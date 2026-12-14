#!/usr/bin/env bash
#
# backup.sh
# Author: Shivam Singh Bisht (2601060041)
#
# Creates a timestamped compressed backup of a folder.
#
# Usage:
#   chmod +x ShellScripts/backup.sh
#   ./ShellScripts/backup.sh <source-folder>
#
# Backups are written to ~/DeveloperPortfolio_Backups/ and every run is
# recorded in ~/DeveloperPortfolio_Backups/backup.log.
#
set -u

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

if [ "$#" -ne 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE="$1"

mkdir -p "$BACKUP_DIR"

if [ ! -d "$SOURCE" ]; then
  echo "Error: folder '$SOURCE' does not exist."
  echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $SOURCE | folder not found" >> "$LOG_FILE"
  exit 1
fi

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")" 2>/dev/null; then
  SIZE="$(du -h "$ARCHIVE" | cut -f1)"
  echo "Backup created successfully."
  echo "File: $ARCHIVE"
  echo "Size: $SIZE"
  echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $SOURCE | $ARCHIVE | $SIZE" >> "$LOG_FILE"
  exit 0
else
  echo "Error: backup failed. Check that the folder is readable and disk space is available."
  echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $SOURCE | tar error" >> "$LOG_FILE"
  exit 1
fi

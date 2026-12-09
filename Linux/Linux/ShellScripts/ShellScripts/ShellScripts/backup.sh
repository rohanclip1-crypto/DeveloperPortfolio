#!/bin/bash
# Author: Rohan Tomar (2601420022)

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Directory '$1' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" "$1" 2>/dev/null

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
    echo "Backup successful: $ARCHIVE_NAME (Size: $SIZE)"
    echo "[$TIMESTAMP] SUCCESS: Created $ARCHIVE_NAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "[$TIMESTAMP] FAILED: Backup error" >> "$BACKUP_DIR/backup.log"
    exit 1
fi

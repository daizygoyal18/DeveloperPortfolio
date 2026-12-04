#!/usr/bin/env bash
# Author: Daizy Goyal
# Roll Number: 2601010168
# Description: Creates a timestamped compressed backup of a given folder and logs the result

if [ $# -lt 1 ] || [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_FILE"

mkdir -p "$BACKUP_DIR"

SOURCE_ABS=$(cd "$SOURCE_FOLDER" && pwd)
SOURCE_PARENT=$(dirname "$SOURCE_ABS")
SOURCE_BASE=$(basename "$SOURCE_ABS")

if tar -czf "$BACKUP_PATH" -C "$SOURCE_PARENT" "$SOURCE_BASE"; then
    BACKUP_SIZE=$(du -h "$BACKUP_PATH" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "File: $BACKUP_PATH"
    echo "Size: $BACKUP_SIZE"
    echo "[$LOG_TIMESTAMP] SUCCESS | Source: $SOURCE_ABS | Archive: $BACKUP_FILE | Size: $BACKUP_SIZE" >> "$LOG_FILE"
else
    echo "Error: Backup failed for '$SOURCE_FOLDER'."
    echo "[$LOG_TIMESTAMP] FAILED | Source: $SOURCE_ABS" >> "$LOG_FILE"
    exit 1
fi

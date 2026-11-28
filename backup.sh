#!/bin/bash

SOURCE="/mnt/c/Users/others/my files"
DEST="/mnt/c/Users/others/backups"

# if source file does not exist, echo and exit
if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
    echo "Source directory does not exist: $SOURCE"
    exit 1
fi

# Makes the destination directory if it does not exist
mkdir -p "$DEST"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$DEST/backup_$DATE.zip"

SOURCE_PARENT=$(dirname -- "$SOURCE")
SOURCE_NAME=$(basename -- "$SOURCE")

# Adds a zipped backup of the source directory to the destination directory.
# Travels to the parent directory of the source first, 
# so the source folder itself is included in the zip
if (cd "$SOURCE_PARENT" && zip -r "$BACKUP_FILE" "$SOURCE_NAME"); then
    echo "Backup created successfully: $BACKUP_FILE"
else
    echo "Backup failed"
    exit 1
fi
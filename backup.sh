#!/bin/bash

SOURCE="/mnt/c/Users/others/my files"
DEST="/mnt/c/Users/others/backups"

## Optional arguments -----

# check for valid number of arguments
if [ $# -gt 2 ]; then
    echo "Incorrect number of arguments"
    echo "Usage: ./backup.sh [source] [destination]"
    exit 1
fi

# set source and destination from supplied arguments
if [ $# -gt 0 ]; then
    SOURCE="$1"
    if [ $# -gt 1 ]; then
        DEST="$2"
    fi
fi

# if source file does not exist, echo and exit
if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
    echo "Source directory does not exist: $SOURCE"
    exit 1
fi

# Makes the destination directory if it does not exist
mkdir -p "$DEST"


## Backup process -----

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
#!/bin/bash

source ./backup.conf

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

# Add source to the source array if source is not empty.
# May result in duplicate entries
if [ -n "$SOURCE" ]; then
    SOURCE_ARRAY+=("$SOURCE")
fi

# if source file does not exist, echo and exit
if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
    echo "Source directory does not exist: $SOURCE"
    exit 1
fi


# Set dest to an absolute path so it is not relative to source.
# Will be needed when using source array, where source changes
DEST=$(realpath "$DEST")

# makes the destination directory if it does not exist
if (! mkdir -p "$DEST"); then
    echo "Destination directory could not be created: $DEST"
    exit 1
fi


## Backup process -----

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$DEST/backup_$DATE.zip"

# Adds a zipped backup of each source file to the destination directory:
# - Travels to the parent directory of each source first, 
#   so the source folder itself is included in the zip.
# - Skips over invalid sources.

for SOURCE in "${SOURCE_ARRAY[@]}"; do
    SOURCE=$(realpath "$SOURCE")

    if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
        echo "Source file/directory does not exist: $SOURCE"
        continue
    fi

    SOURCE_PARENT=$(dirname -- "$SOURCE")
    SOURCE_NAME=$(basename -- "$SOURCE")

    if ! (cd "$SOURCE_PARENT" && zip -r "$BACKUP_FILE" "$SOURCE_NAME"); then
        echo "Backup failed for source: $SOURCE"
        continue
    fi
done

echo "Backup complete: $BACKUP_FILE"
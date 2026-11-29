#!/bin/bash

source ./backup.conf

## Optional Arguments -----

# Check for valid number of arguments
if [ $# -gt 2 ]; then
    echo "Incorrect number of arguments"
    echo "Usage: ./backup.sh [source] [destination]"
    exit 1
fi

# Set source and destination from supplied arguments
if [ $# -gt 0 ]; then
    SOURCE="$1"
    if [ $# -gt 1 ]; then
        DEST="$2"
    fi
fi

# Replace the source array with single source if provided,
# or with default source if array is empty
if [[ $# -gt 0 || ${#SOURCE_ARRAY[@]} -eq 0 ]]; then
    SOURCE_ARRAY=("$SOURCE")
fi


# Set dest to an absolute path so it is not relative to source.
ABS_DEST=$(realpath "$DEST")

# Make the destination directory if it does not exist
if (! mkdir -p "$ABS_DEST"); then
    echo "Destination directory could not be created: $DEST" >&2
    exit 1
fi


## Backup Process -----

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$ABS_DEST/backup_$DATE.zip"

# Add a zipped backup of each source file to the destination directory:
# - Travels to the parent directory of each source first, 
#   so the source folder itself is included in the zip.
# - Skips over invalid sources.

for SOURCE in "${SOURCE_ARRAY[@]}"; do
    SOURCE=$(realpath "$SOURCE")

    # Check if the source exists
    if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
        echo "Source file/directory does not exist: $SOURCE" >&2
        echo "Backup skipped for invalid source file/directory" >&2
        continue
    fi

    SOURCE_PARENT=$(dirname -- "$SOURCE")
    SOURCE_NAME=$(basename -- "$SOURCE")

    # Perform backup with zip
    # - Each source zips to the same destination zip file
    if ! (cd "$SOURCE_PARENT" && zip -r "$BACKUP_FILE" "$SOURCE_NAME"); then
        echo "Backup failed for source: $SOURCE" >&2
        echo "Backup skipped for invalid source file/directory" >&2
        continue
    fi
done

echo "Backup complete: $BACKUP_FILE"
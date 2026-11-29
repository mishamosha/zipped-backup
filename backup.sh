#!/bin/bash

source ./backup.conf

## Optional Arguments -----

# Check for valid number of arguments
if [ $# -gt 2 ]; then
    echo "Incorrect number of arguments"
    echo "Usage: ./backup.sh [source] [destination]"
    exit 1
fi

# Set source and destination from arguments, if applicable
# Note: assumes 1st arg is always the source; currently no way
# to specify only the dest
if [ $# -gt 0 ]; then
    SOURCE="$1"
    if [ $# -gt 1 ]; then
        DEST="$2"
    fi
fi

# Replace the source array with single source if provided,
# else with default source IF array is empty
# Note: this means that, when no arguments are supplied,
# a non-empty SOURCE_ARRAY always holds precedence over
# the default SOURCE, as opposed to the other way around.
if [[ $# -gt 0 || ${#SOURCE_ARRAY[@]} -eq 0 ]]; then
    SOURCE_ARRAY=("$SOURCE")
fi


# Set dest to an absolute path so it is not relative to source/user.
# Necessary for main loop, when the sources change
ABS_DEST=$(realpath "$DEST")

# Make the destination directory if it does not exist,
# including any nested directories needed to reach it (-p)
# - More convenient, but can need annoying cleanup
#   if wrong filepath given. May be changed
# Note: error msg uses intended DEST, since ABS_DEST is blank when DEST is invalid
if (! mkdir -p "$ABS_DEST"); then
    echo "Destination directory could not be created: $DEST" >&2
    exit 1
fi


## Backup Process -----

# Set the folder to contain the backup
# Results in double-folder when only one folder is backed up:
# intended behavior, as it preserves original folder name
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$ABS_DEST/backup_$DATE.zip"


# Loop: add a zipped backup of each source file to the destination directory
# - Skips over invalid sources instead of exiting script, for convenience
#   - Note: results in empty backup if no sources valid
# Note: rewrites the SOURCE variable, as SOURCE is not used afterward and I simply liked the name
#  - In-loop variable name SOURCE may be swapped without consequence

for SOURCE in "${SOURCE_ARRAY[@]}"; do
    SOURCE=$(realpath "$SOURCE")

    # Check if the source exists, as a file OR directory, since zip works on both
    if [[ ! -d "$SOURCE" && ! -f "$SOURCE" ]]; then
        echo "Source file/directory does not exist: $SOURCE" >&2
        echo "Backup skipped for invalid source file/directory" >&2
        continue
    fi

    SOURCE_PARENT=$(dirname -- "$SOURCE")
    SOURCE_NAME=$(basename -- "$SOURCE")

    # Perform backup with zip
    # - Travels to the parent directory of each source first 
    #   - Convenience for directories, to preserve file structure
    #   - Necessary for files, since cannot cd into a single file
    # - Each source zips separately, then sends to the same destination zip folder
    #   - May potentially lose storage, but eliminates need for temp archive
    if ! (cd "$SOURCE_PARENT" && zip -r "$BACKUP_FILE" "$SOURCE_NAME"); then
        echo "Backup failed for source: $SOURCE" >&2
        echo "Backup skipped for invalid source file/directory" >&2
        continue
    fi
done

# Signifies end of script, not success
# EG, no sources were valid, yet empty backup folder is still created
# To fix: if backup file is empty, delete it and report failure
#  - More time-convenient than pre-checking sources for validity
echo "Backup complete: $BACKUP_FILE"

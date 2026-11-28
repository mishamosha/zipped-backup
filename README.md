# Zipped Backup
**A script that creates a zipped backup of the specified file or folder.**

## The Problem
Like many before me, I have fallen to hubris: lost many files after a sudden device failure. I'd made backups for individual programs/folders, but found it too arduous to copy them all to my USB. This script intends tp simplify the backup process by copying these files to a pre-zipped folder.

## How it Works

![MVP system diagram](images/backup-diagram.png)
Once activated, whether manually or scheduled, the main script will read the config file to determine the source (files to be backed up) and destination (where the zipped folder will be placed). It then compresses the source files with ZIP and adds the created file to the destination folder. If the destination folder does not exist, it will be created.

Currently only backs up a single file or folder.

## Roadmap
![Eisenhower matrix for this project](images/backup-eisenhower.png)

MVP: complete
- [x] Initial repo
- [x] Add bash script
- [x] Add arguments to script
- [x] v1.0: Confirm MVP

Additional features:
- [x] Add config file
- [ ] Ability to select multiple folders

## Tech Stack
Language: **Bash**
Output type: **ZIP file**
Utilities/Commands: 
- **zip**: file compression algorithm
- **cron**: sets the script to run on a schedule.
- **chmod**: modifies permissions, to allow the script to execute  

This project is intended to run in WSL.


## Setup
### Zip
This script requires zip to run. Check if you have it installed with
    **$  zip -v**

If you receive the error "Command 'zip' not found, but can be installed with: sudo apt install zip," then install it as stated, with
    **$ sudo apt install zip**


### Set permissions
To make the script runnable, navigate to the folder you downloaded it to and use  
    **$ chmod +x backup.sh**


### Setting the default source + destination
In **backup.conf**, edit the lines:  
    **SOURCE="source-filepath"**  
    **DEST="destination-filepath"**  
to instead use the WSL file paths of your source and destination folders. Keep the quotes.

Example:  
   **SOURCE="/mnt/c/Users/user/my files"**  
   **DEST="/mnt/c/Users/user/backups"**

### Usage
After setup, run the script with 

    $ ./backup.sh [source filepath] [destination filepath]

Both arguments are optional. If only one is supplied, it is assumed to be the source filepath. If none are supplied, the script will use the default values defined in **backup.conf**.

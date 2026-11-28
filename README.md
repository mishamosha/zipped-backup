# Zipped Backup
**A script that creates a zipped backup of specified files & folders.**

## The Problem
Like many before me, I have fallen to hubris: lost many files after a sudden device failure. I'd made backups for individual programs/folders, but found it too arduous to copy them all to my USB. Therefore, I am simplifying the process by creating a script that moves my files to a pre-zipped folder for me.

## How it Works

![diagram](images/backup-diagram.png)
Once activated, whether manually or scheduled, the main script will read the config file to determine the source (files to be backed up) and destination (where the zipped folder will be placed). It then compresses the source files with ZIP and adds the created file to the destination folder. If the destination folder does not exist, it will be created.

Currently only backs up a single directory.

## Roadmap
![Eisenhower matrix for this project](images/backup-eisenhower.png)

- [x] Initial repo
- [x] Add bash script
- [x] Add arguments to script
- [ ] Add config file
- [ ] Confirm MVP (as defined in Eisenhower matrix above)
- [ ] Feature scheduling: v2+

## Tech Stack
Language: **Bash**
Output type: **ZIP file**
Utilities/Commands: 
- **zip**: file compression algorithm
- **cron**: sets the script to run on a schedule.
- **chmod**: modifies permissions, to allow the script to execute  

This project is intended to run in WSL.


## Setup
#### Zip
This script requires zip to run. Check if you have it installed with

    $  zip -v

If you receive the error "Command 'zip' not found, but can be installed with: sudo apt install zip," then install it as stated, with
    
    $ sudo apt install zip 


#### Set permissions
To make the script runnable, navigate to the folder you downloaded it to and use  

    $ chmod +x backup.sh
in terminal.

#### Setting the default source + destination
In **backup.sh**, edit these lines (lines 3 & 4):

    SOURCE="/mnt/c/Users/others/my files"
    DEST="/mnt/c/Users/others/backups"

to use the WSL file paths of your source and destination folders. Keep the quotes.

    SOURCE="[file path of folder to back up]"
    DEST="[destination file path (will be created if doesn't already exist)]"

### Usage
After setup, run the script with 

    $ ./backup.sh [source filepath] [destination filepath]

Both arguments are optional. If only one is supplied, it is assumed to be the source filepath. If none are supplied, the script will use default values.
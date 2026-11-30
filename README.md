# Zipped Backup
**A script that creates a zipped backup of the specified file or folder.**

## The Problem
Like many before me, I have fallen to hubris: lost many files after a sudden device failure. I found it too tedious to copy each individually backed-up file to a USB, as many important files are stored in various locations, and transfer often necessitates previous backups to be overwritten for each file. This script intends to simplify the backup process by copying these files to a pre-zipped folder for ease of transfer.

## How it Works

![MVP system diagram](images/backup-diagram.png)
Once activated, whether manually or scheduled, the main script will read the config file to determine the source (files to be backed up) and destination (where the zipped folder will be placed). It then compresses the source files with ZIP and adds the created file to the destination folder. If the destination folder does not exist, it will be created.


## Roadmap
![Eisenhower matrix for this project](images/backup-eisenhower.png)

v1.0: MVP
- [x] Initial repo
- [x] Add bash script
- [x] Add arguments to script
- [x] Confirm MVP

v2.0: Multiple Source Files
-  [x] Add config file
- [x] Ability to back up multiple files at once
- [x] Choose between multi- and single-file backup:
  - [x] Add default multi-file array to config file
  - [x] Select multi- or single-file backup by arguments and default values
- [x] Comment cleanup

Possible future features:
- [ ] Windows filepath compatibility
- [ ] Automatic scheduler
- [ ] Further control via arguments
  - [ ] Scheduled backup frequency customization
  - [ ] Set default config values
  - [ ] Add paths to source array


## Tech Stack
Language: **Bash**  
Output type: **ZIP file**  
Utilities/Commands:  
- **zip**: file compression algorithm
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
    **SOURCE="/path/to/source"**  
    **DEST="/path/to/destination"**  
to instead use the WSL file paths of your source and destination files/folders. Keep the quotes.

Example:  
   **SOURCE="/mnt/c/Users/user/my files"**  
   **DEST="/mnt/c/Users/user/backups"**

#### **Multiple default files**
In **backup.conf**, edit the line:  
**SOURCE_ARRAY=()**  
to contain the WSL file paths of each source you wish to back up. (Duplicate sources will re-zip, but will not appear multiple times in the resulting folder.)

The format for the array is as follows:  
    **SOURCE_ARRAY=( "/path/to/source1" "/path/to/source2" )**

If SOURCE_ARRAY is not empty, running the script with no arguments will back up all sources from it by default, rather than from SOURCE.


### Usage
After setup, run the script with 

    $ ./backup.sh [source filepath] [destination filepath]

Both arguments are optional.  
If only one is supplied, it is assumed to be the source filepath, and the destination will be set to the default DEST in **backup.conf**.  
If none are supplied, the script will use the default values defined in **backup.conf**:
- If SOURCE_ARRAY is not empty, all listed sources in it will be added to the backup.
- If SOURCE_ARRAY is empty, only the default SOURCE will be backed up.


### Demo
#### Epic awesome video demo: 
https://youtu.be/6UuU6Hc3Zt4

#### Example output of usage:
Expected terminal output from default usage with defined array:
![](images/example1.png)

With single and double arguments:
![](images/example2.png)

Result in backups file after all 3:
![](images/example3.png)

Contents of zip file:
![](images/example4.png)
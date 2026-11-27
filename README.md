# Simple Backup  
**A script that creates a zipped backup of specified files & folders.**

## Problem


## How it works

![diagram](images/backup-diagram.png)
Once activated, whether manually or scheduled, the main script will read the config file to determine the source (files to be backed up) and destination (where the zipped folder will be placed). It then compresses the source files with ZIP and adds the created file to the destination folder. If the destination folder does not exist, it will be created.

## Roadmap
![Eisenhower matrix for this project](images/backup-eisenhower.png)

- [x] Initial repo
- [] Add bash script
- [ ] Confirm MVP (as defined in Eisenhower matrix above)
- [ ] Feature scheduling: v2+

## Tech Stack
Language: **bash**
Utilities/Commands: 
- **zip**: file compression algorithm
- **cron**: sets the script to run on a schedule.
- **chmod**: modifies permissions, to allow the script to execute

Output type: **ZIP file**

## Setup
No setup for initial commit.
# Cleanup Logs Shell Script

Linux shell automation script to find and delete old log files automatically.

## Features
- Deletes `.log` files older than 30 days
- Uses `find` and `mtime`
- Includes logging support
- Error handling for missing directories

## Technologies Used
- Bash
- Linux
- find command

## Script Workflow
1. Validate log directory
2. Search old log files
3. Delete files older than 30 days
4. Log cleanup activity

## Usage

```bash
chmod +x clean_logs.sh
./clean_logs.sh

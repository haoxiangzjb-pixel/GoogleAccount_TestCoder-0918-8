#!/bin/bash

# Script to create a backup of a file with a random name

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random name for the backup using date and random
backup_name=$(date +%s%N)-$$-$RANDOM
backup_path="/workspace/$backup_name"

# Create the backup
cp "$file_to_backup" "$backup_path"

echo "Backup created: $backup_path"
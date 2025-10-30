#!/bin/bash
# Script to list running processes/services and save to a file with random name
# This mimics the PowerShell Get-Service | Where-Object {$_.Status -eq "Running"} functionality

# Generate a random filename
random_name=$(mktemp --suffix=.txt)
random_filename=$(basename "$random_name")
rm "$random_name"  # Remove the temporary file, we just want the name

echo "Listing running processes..."

# In this environment, use ps to list running processes
# This command lists all running processes
ps aux --no-headers > "$random_filename"

echo "Running processes have been saved to $random_filename"

# Show the content of the created file (first 10 lines)
echo "File contents (first 10 lines):"
head -10 "$random_filename"
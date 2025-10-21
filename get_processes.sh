#!/bin/bash
# Script to get list of processes and save to a file with random name

# Get the list of processes (equivalent to PowerShell's Get-Process)
processes=$(ps aux)

# Generate a random filename
random_filename="processes_$(shuf -i 1-10000 -n 1).txt"

# Save the processes list to the file
echo "$processes" > "$random_filename"

echo "Process list saved to: $random_filename"
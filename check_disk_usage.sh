#!/bin/bash

# Check disk usage and alert if over 80%

# Get the disk usage percentage for the root filesystem
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}%"
    # You can add additional alert mechanisms here (e.g., email, logging)
else
    echo "Disk usage is ${usage}% - within acceptable limits"
fi
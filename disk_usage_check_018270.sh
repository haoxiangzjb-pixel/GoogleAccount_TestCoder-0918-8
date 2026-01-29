#!/bin/bash

# Disk usage check script
THRESHOLD=80

# Get disk usage for root filesystem (excluding tmpfs and other virtual filesystems)
while read -r line; do
    usage=$(echo "$line" | awk '{print $5}' | sed 's/%//')
    mountpoint=$(echo "$line" | awk '{print $6}')
    
    # Skip if usage is not a number (header line)
    [[ ! "$usage" =~ ^[0-9]+$ ]] && continue
    
    if [ "$usage" -gt "$THRESHOLD" ]; then
        echo "ALERT: Disk usage on $mountpoint is at ${usage}% (threshold: ${THRESHOLD}%)"
    fi
done < <(df -hP 2>/dev/null)

echo "Disk usage check completed."

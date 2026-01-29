#!/bin/bash

# Disk usage monitoring script
# Checks disk usage and alerts if over 80%

THRESHOLD=80

# Get disk usage for root filesystem (excluding tmpfs and other virtual filesystems)
df -h | grep -E '^/dev/' | while read -r line; do
    # Extract usage percentage (remove % sign)
    usage=$(echo "$line" | awk '{print $5}' | tr -d '%')
    mount_point=$(echo "$line" | awk '{print $6}')
    
    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo "ALERT: Disk usage on $mount_point is at ${usage}% (threshold: ${THRESHOLD}%)"
    fi
done

# Check if no alerts were raised
if ! df -h | grep -E '^/dev/' | awk '{print $5}' | tr -d '%' | grep -q "^$THRESHOLD$\|^[8-9][0-9]\|[0-9]\{3,\}$"; then
    echo "All disk usage is below ${THRESHOLD}% threshold."
fi

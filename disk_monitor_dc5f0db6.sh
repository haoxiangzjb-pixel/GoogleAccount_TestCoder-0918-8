#!/bin/bash

# Disk usage monitoring script
# Alerts if disk usage exceeds 80%

THRESHOLD=80

# Get disk usage percentage for root partition (remove % sign)
USAGE=$(df / | awk 'NR==2 {gsub(/%/,""); print $5}')

# Get the mount point
MOUNT_POINT=$(df / | awk 'NR==2 {print $6}')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage on $MOUNT_POINT is at ${USAGE}%, which exceeds the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "OK: Disk usage on $MOUNT_POINT is at ${USAGE}%"
    exit 0
fi

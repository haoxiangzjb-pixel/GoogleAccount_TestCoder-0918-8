#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % symbol)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the threshold of ${THRESHOLD}%"
    # You could add additional alerting here, such as sending an email
    # mail -s "Disk Usage Alert" user@example.com <<< "Disk usage is ${USAGE}%"
else
    echo "Disk usage is ${USAGE}%, which is within acceptable limits."
fi
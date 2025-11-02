#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N | cut -c1-10).sh"

# Copy the memory check script to the new random-named file
cp /workspace/memory_check.sh /workspace/$random_name

# Make the new script executable
chmod +x /workspace/$random_name

echo "Memory check script created with random name: $random_name"
echo "Location: /workspace/$random_name"
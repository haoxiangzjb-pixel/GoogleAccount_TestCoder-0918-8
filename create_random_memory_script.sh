#!/bin/bash

# Generate a random name for the memory checking script
random_name="memory_check_$(openssl rand -hex 6).sh"

# Copy the memory checking script to the randomly named file
cp /workspace/memory_check.sh /workspace/"$random_name"

# Make the new file executable
chmod +x /workspace/"$random_name"

echo "Memory checking script created with random name: $random_name"
echo "File location: /workspace/$random_name"
#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Get memory usage information
memory_info=$(free -h)

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s%N).sh"

# Create the output file and write memory information
{
    echo "# Memory usage report generated on $(date)"
    echo "# System memory usage:"
    echo "$memory_info"
    echo ""
    echo "# Additional memory details:"
    echo "Total memory: $(free -h | awk 'NR==2 {print $2}')"
    echo "Used memory: $(free -h | awk 'NR==2 {print $3}')"
    echo "Free memory: $(free -h | awk 'NR==2 {print $4}')"
    echo "Available memory: $(free -h | awk 'NR==2 {print $7}')"
    echo ""
    echo "# Memory usage percentage:"
    echo "$(free | awk 'NR==2{printf "Memory Usage: %.2f%%\n", $3*100/$2 }')"
} > "$random_filename"

echo "Memory usage information saved to: $random_filename"
echo ""
echo "File contents:"
cat "$random_filename"
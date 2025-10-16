#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report - $(date)"
echo "=================================="

# Display memory usage in human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "------------------------------"
# More detailed memory information
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Top 5 processes using most memory:"
echo "------------------------------------"
# Show top 5 processes by memory usage
ps aux --sort=-%mem | head -6

# Save the report to a timestamped file
timestamp=$(date +"%Y%m%d_%H%M%S")
filename="memory_report_$timestamp.txt"
echo "Saving detailed report to $filename"

# Generate detailed report
{
    echo "Memory Usage Report - $(date)"
    echo "=================================="
    free -h
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    echo ""
    echo "Top 10 processes by memory usage:"
    echo "------------------------------------"
    ps aux --sort=-%mem | head -11
} > "$filename"

echo "Report saved successfully!"
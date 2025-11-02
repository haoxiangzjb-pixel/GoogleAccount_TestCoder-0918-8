#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "=================================="
    
    # Get memory information from /proc/meminfo
    total_mem=$(grep 'MemTotal' /proc/meminfo | awk '{print $2}')
    free_mem=$(grep 'MemFree' /proc/meminfo | awk '{print $2}')
    available_mem=$(grep 'MemAvailable' /proc/meminfo | awk '{print $2}')
    
    # Calculate used memory
    used_mem=$((total_mem - free_mem))
    
    # Convert to MB for easier reading
    total_mb=$((total_mem / 1024))
    used_mb=$((used_mem / 1024))
    free_mb=$((free_mem / 1024))
    available_mb=$((available_mem / 1024))
    
    # Calculate usage percentage using bash arithmetic
    usage_percent=$((used_mem * 100 / total_mem))
    
    echo "Total Memory: $total_mb MB"
    echo "Used Memory:  $used_mb MB"
    echo "Free Memory:  $free_mb MB"
    echo "Available Memory: $available_mb MB"
    echo "Usage: $usage_percent%"
    
    # Visual representation
    echo -n "Memory Usage Bar: ["
    used_blocks=$((usage_percent / 2))
    for ((i=0; i<used_blocks; i++)); do
        echo -n "#"
    done
    for ((i=used_blocks; i<50; i++)); do
        echo -n "-"
    done
    echo "]"
    
    echo ""
    
    # Show top 10 memory-consuming processes
    echo "Top 10 Memory-Consuming Processes:"
    ps aux --sort=-%mem | head -11
}

# Call the function
check_memory_usage
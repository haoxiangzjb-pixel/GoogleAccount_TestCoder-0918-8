#!/bin/bash

# Create a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Copy the memory check script content to the random filename
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report - $(date)"
echo "=================================="

# Display memory information
free -h

echo ""
echo "Detailed Memory Information:"
echo "------------------------------"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf "%.2f", ($used_mem*100)/$total_mem}")
echo "Memory Usage: $mem_percentage%"

echo ""
echo "Top 5 Memory-Consuming Processes:"
echo "----------------------------------"
ps aux --sort=-%mem | head -6
EOF

# Make the random file executable
chmod +x "$random_filename"

echo "Memory check script created at: $random_filename"
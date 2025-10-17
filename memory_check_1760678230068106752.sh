#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "----------------------------------------"

# 使用free命令获取内存信息
free -h

echo "----------------------------------------"
echo "详细内存信息:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"

echo "----------------------------------------"
echo "内存使用率百分比:"
total_mem=$(free | awk "NR==2{print \$2}")
used_mem=$(free | awk "NR==2{print \$3}")
mem_percent=$(awk "BEGIN {printf \"%.2f\", ${used_mem}/${total_mem}*100}")
echo "内存使用率: ${mem_percent}%"

echo "----------------------------------------"
echo "完成"

#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "========================================"

# 使用free命令获取内存信息
free -h

echo "----------------------------------------"
# 使用/proc/meminfo获取更详细的内存信息
echo "详细内存信息:"
echo "总内存: $(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
echo "可用内存: $(grep MemAvailable /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
echo "已使用内存: $(echo "$(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024}')" - "$(grep MemAvailable /proc/meminfo | awk '{print $2/1024/1024}')" | bc) GB"

echo "----------------------------------------"
# 显示内存使用率百分比
total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available_mem=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used_mem=$((total_mem - available_mem))
mem_usage_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)

echo "内存使用率: ${mem_usage_percentage}%"

# 检查是否有内存使用过高的进程
echo "----------------------------------------"
echo "内存使用最多的10个进程:"
ps aux --sort=-%mem | head -11
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "=================================="

# 使用free命令获取内存信息
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", $used_mem*100/$total_mem}")
echo "内存使用率: ${mem_percentage}%"

echo ""
echo "交换空间使用情况："
swapon --show

echo ""
echo "内存使用最高的前5个进程："
ps aux --sort=-%mem | head -6

echo ""
echo "完成内存使用情况检查"
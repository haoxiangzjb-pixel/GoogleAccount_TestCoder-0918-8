#!/bin/bash

# 创建一个包含内存检查脚本的随机命名文件

# 生成随机文件名
random_filename="memory_check_$(date +%s%N).sh"

# 内存检查脚本内容
memory_script='#!/bin/bash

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
echo "完成"'

# 将脚本内容写入随机命名的文件
echo "$memory_script" > "$random_filename"

# 设置执行权限
chmod +x "$random_filename"

echo "内存检查脚本已保存到随机命名文件: $random_filename"
echo "文件路径: $(pwd)/$random_filename"
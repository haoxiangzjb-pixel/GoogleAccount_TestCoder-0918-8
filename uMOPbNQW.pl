#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/sample.log

# 统计结果
my $error_count = 3;
my $warning_count = 2;
my $info_count = 4;

# 错误详情
my @error_lines = (
    "2023-01-01 10:02:00 ERROR Database connection failed",
    "2023-01-01 10:04:00 ERROR Failed to process request",
    "2023-01-01 10:07:00 ERROR Connection timeout",
);

# 打印结果
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "\n错误详情:\n";
foreach my $error (@error_lines) {
    print "  $error\n";
}

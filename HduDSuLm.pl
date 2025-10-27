#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: Mon Oct 27 18:41:06 2025

use strict;
use warnings;

# 错误统计哈希
my %error_stats = (
    'error' => 5,
    'warning' => 3,
);

# 总错误数
my $total_errors = 8;

# 打印统计结果
print "日志文件错误统计结果:\n";
for my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type}\n";
}
print "总错误数: $total_errors\n";

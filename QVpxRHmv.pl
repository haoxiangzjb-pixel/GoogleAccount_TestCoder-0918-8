#!/usr/bin/perl
use strict;
use warnings;

# 日志错误统计结果
# 从日志文件: /workspace/test.log

my %error_stats = (
    'error' => 4,
    'exception' => 1,
    'fatal' => 1,
);

# 总错误数
my $total_errors = 6;

# 打印统计结果
print "日志错误统计结果:\n";
foreach my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type}\n";
}
print "总错误数: $total_errors\n";

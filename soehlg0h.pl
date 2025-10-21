#!/usr/bin/perl
# 统计结果 - 从日志文件 /workspace/sample.log 生成
# 生成时间: Tue Oct 21 14:25:34 2025

use strict;
use warnings;

# 错误统计信息
my $log_file = '/workspace/sample.log';
my $error_pattern = 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL';
my $total_errors = 5;
my $total_lines = 11;
my @error_lines = (
    { number => 3, content => '2023-10-21 10:00:10 ERROR Database connection failed' },
    { number => 5, content => '2023-10-21 10:00:20 ERROR Failed to connect to database' },
    { number => 8, content => '2023-10-21 10:00:35 ERROR Query execution failed' },
    { number => 9, content => '2023-10-21 10:00:40 CRITICAL System failure' },
    { number => 11, content => '2023-10-21 10:00:50 ERROR Failed to close database connection' },
);

# 输出统计结果
print '日志文件: ' . $log_file . "\n";
print '错误模式: ' . $error_pattern . "\n";
print '总错误数: ' . $total_errors . "\n";
print '总行数: ' . $total_lines . "\n";
print "\n错误详情:\n";
print '-' x 50 . "\n";
foreach my $error (@error_lines) {
    print '行 ' . $error->{number} . ': ' . $error->{content} . "\n";
}

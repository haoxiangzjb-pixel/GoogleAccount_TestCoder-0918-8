#!/usr/bin/perl
# 从日志文件 '/workspace/test.log' 解析的错误统计结果
# 生成时间: Thu Oct 16 12:13:49 2025

# 总错误数: 7
my %error_counts = (
    'CRITICAL' => 1,
    'ERROR' => 5,
    'FATAL' => 1,
);

# 打印统计结果
print "从日志文件 '/workspace/test.log' 解析的错误统计结果:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}
print "总错误数: 7\n";

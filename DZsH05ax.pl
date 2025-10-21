#!/usr/bin/perl
# 日志文件分析结果
# 原始日志文件: /workspace/test.log

# 错误统计
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 2;

# 错误详情
my @error_lines = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:12:33 ERROR Failed to process request",
    "2023-10-01 10:25:33 ERROR Authentication error",
);

# 打印统计结果
print "日志分析结果:\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";
print "\n错误详情:\n";
foreach my $result_line (\2023-10-01 10:05:23 ERROR Database connection failed 2023-10-01 10:12:33 ERROR Failed to process request 2023-10-01 10:25:33 ERROR Authentication error) {
    print "\$result_line\n";
}

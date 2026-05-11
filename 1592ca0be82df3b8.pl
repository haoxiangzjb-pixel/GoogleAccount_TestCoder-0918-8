#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径（可通过命令行参数指定，默认为 sample.log）
my $log_file = $ARGV[0] || "sample.log";

# 检查文件是否存在
unless (-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在\n";
}

# 统计错误次数
my %error_count;
my $total_errors = 0;

open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

while (my $line = <$fh>) {
    chomp $line;
    # 匹配包含 ERROR 的行
    if ($line =~ /ERROR\s+(.+)/i) {
        my $error_msg = $1;
        # 提取错误类型（取第一个单词或短语作为错误类型）
        $error_msg =~ s/^\s+|\s+$//g;  # 去除首尾空格
        $error_count{$error_msg}++;
        $total_errors++;
    }
}

close($fh);

# 输出统计结果
print "=" x 50 . "\n";
print "日志文件错误统计报告\n";
print "=" x 50 . "\n";
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "-" x 50 . "\n";
print "错误详情:\n";

if (%error_count) {
    # 按错误次数降序排序
    foreach my $error (sort { $error_count{$b} <=> $error_count{$a} } keys %error_count) {
        printf "  %-40s : %d 次\n", $error, $error_count{$error};
    }
} else {
    print "  未发现错误记录\n";
}

print "=" x 50 . "\n";

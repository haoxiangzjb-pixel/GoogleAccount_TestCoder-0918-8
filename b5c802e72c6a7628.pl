#!/usr/bin/perl
use strict;
use warnings;

# 日志错误统计脚本
# 用法: perl script.pl [日志文件路径]
# 如果不提供参数，默认读取 stdin

my $log_file = shift @ARGV;
my $fh;

if (defined $log_file) {
    open($fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";
} else {
    $fh = *STDIN;
}

my %error_counts;
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    # 匹配包含 ERROR 的行（不区分大小写）
    if ($line =~ /ERROR/i) {
        $total_errors++;
        # 尝试提取错误类型或消息（假设 ERROR 后面跟着错误信息）
        if ($line =~ /ERROR[:\s]+(.+)$/i) {
            my $error_msg = $1;
            # 简化错误消息，只取前50个字符
            $error_msg = substr($error_msg, 0, 50) if length($error_msg) > 50;
            $error_counts{$error_msg}++;
        } else {
            $error_counts{'未知错误'}++;
        }
    }
}

close($fh) if defined $log_file;

# 输出统计结果
print "=" x 60 . "\n";
print "日志错误统计报告\n";
print "=" x 60 . "\n";
print "总错误次数: $total_errors\n\n";

if (%error_counts) {
    print "错误类型分布:\n";
    print "-" x 40 . "\n";
    
    # 按出现次数降序排序
    for my $error (sort { $error_counts{$b} <=> $error_counts{$a} } keys %error_counts) {
        printf "%-50s : %d 次\n", $error, $error_counts{$error};
    }
} else {
    print "未发现具体的错误类型信息。\n";
}

print "=" x 60 . "\n";

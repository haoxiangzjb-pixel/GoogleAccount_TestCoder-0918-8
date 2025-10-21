#!/usr/bin/perl
use strict;
use warnings;

# 日志解析脚本
# 用法: perl this_script.pl <日志文件路径>

if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误计数
my %error_counts;
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误的行
    if ($line =~ /error|fail|critical|warning|exception|fatal/i) {
        if ($line =~ /(error|fail|critical|warning|exception|fatal)/i) {
            my $error_keyword = $1;
            $error_counts{$error_keyword}++;
            $total_errors++;
        } else {
            $error_counts{'other'}++;
            $total_errors++;
        }
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
foreach my $error_type (sort keys %error_counts) {
    print "  $error_type: $error_counts{$error_type}\n";
}

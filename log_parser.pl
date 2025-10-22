#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    print "示例: $0 /var/log/app.log\n";
    print "      $0 /var/log/app.log /tmp/error_stats.txt\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || "error_stats_" . time() . ".txt";

# 检查日志文件是否存在
if (!-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在!\n";
}

# 初始化计数器
my %error_counts = (
    'ERROR' => 0,
    'FATAL' => 0,
    'CRITICAL' => 0,
    'WARNING' => 0,
    'EXCEPTION' => 0
);

my $total_errors = 0;

print "正在解析日志文件: $log_file\n";

# 打开并读取日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查行中是否包含错误关键词（不区分大小写）
    for my $error_type (keys %error_counts) {
        if ($line =~ /\b$error_type\b/i) {
            $error_counts{$error_type}++;
            $total_errors++;
        }
    }
    
    # 额外检查一些常见的错误模式
    if ($line =~ /error/i && $line !~ /\bERROR\b/) {
        $error_counts{'ERROR'}++;
        $total_errors++;
    }
}

close($fh);

print "解析完成!\n";
print "\n错误统计:\n";
print "=" x 30 . "\n";

# 输出统计结果
for my $error_type (sort keys %error_counts) {
    printf "%-12s: %d\n", $error_type, $error_counts{$error_type};
}

printf "\n%-12s: %d\n", "总计", $total_errors;

# 将结果保存到输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh "日志文件: $log_file\n";
print $out_fh "分析时间: " . localtime() . "\n";
print $out_fh "\n错误统计:\n";
print $out_fh "=" x 30 . "\n";

for my $error_type (sort keys %error_counts) {
    printf $out_fh "%-12s: %d\n", $error_type, $error_counts{$error_type};
}

printf $out_fh "\n%-12s: %d\n", "总计", $total_errors;

close($out_fh);

print "\n统计结果已保存到: $output_file\n";

# 如果提供了第二个参数作为输出文件，也创建一个包含此脚本本身的副本
if (@ARGV < 2) {
    # 生成随机命名的.pl文件
    my $random_name = "log_parser_" . int(rand(10000)) . ".pl";
    open(my $script_fh, '<', __FILE__) or die "无法读取当前脚本: $!";
    open(my $new_script_fh, '>', $random_name) or die "无法创建新脚本文件: $!";
    
    while (my $script_line = <$script_fh>) {
        print $new_script_fh $script_line;
    }
    
    close($script_fh);
    close($new_script_fh);
    
    print "脚本已保存到随机命名文件: $random_name\n";
}
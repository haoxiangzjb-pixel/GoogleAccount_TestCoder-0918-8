#!/usr/bin/perl
use strict;
use warnings;

# 日志解析脚本
sub parse_log_errors {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "日志文件不存在: $log_file\n";
    }
    
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /error/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "日志文件: $log_file\n";
    print "错误总数: $error_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0..$#error_lines) {
            print (($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    return $error_count;
}

# 使用示例
if (@ARGV) {
    parse_log_errors($ARGV[0]);
} else {
    print "请提供日志文件路径作为参数\n";
    print "用法: perl $0 <log_file_path>\n";
}

1;

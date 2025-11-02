#!/usr/bin/perl
use strict;
use warnings;

# 高级日志解析脚本
sub parse_log_errors {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "日志文件不存在: $log_file\n";
    }
    
    my $error_count = 0;
    my @error_lines = ();
    my @all_error_types = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含各种错误关键字（不区分大小写）
        if ($line =~ /(error|critical|fatal)/i) {
            $error_count++;
            push @error_lines, $line;
            
            # 检测错误类型
            if ($line =~ /error/i) {
                push @all_error_types, "ERROR";
            } elsif ($line =~ /critical/i) {
                push @all_error_types, "CRITICAL";
            } elsif ($line =~ /fatal/i) {
                push @all_error_types, "FATAL";
            }
        }
    }
    
    close($fh);
    
    print "日志文件: $log_file\n";
    print "错误总数: $error_count\n";
    
    # 统计各种错误类型的数量
    my %error_type_count;
    for my $type (@all_error_types) {
        $error_type_count{$type}++;
    }

    print "错误类型统计:\n";
    for my $type (keys %error_type_count) {
        print "  $type: $error_type_count{$type}\n";
    }
    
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

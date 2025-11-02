#!/usr/bin/perl
use strict;
use warnings;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
my $random_filename = generate_random_filename();

print "请输入日志文件路径（或直接按回车使用示例日志）: ";
chomp(my $log_file = <STDIN>);

# 如果用户没有输入文件路径，则创建一个示例日志文件
if ($log_file eq '') {
    $log_file = '/tmp/advanced_example.log';
    open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!";
    print $fh "2023-01-01 10:00:01 INFO Application started\n";
    print $fh "2023-01-01 10:00:05 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:00:10 INFO Processing data\n";
    print $fh "2023-01-01 10:00:15 CRITICAL System failure\n";
    print $fh "2023-01-01 10:00:20 WARN Warning message\n";
    print $fh "2023-01-01 10:00:25 FATAL Application crash\n";
    print $fh "2023-01-01 10:00:30 DEBUG Debug info\n";
    print $fh "2023-01-01 10:00:35 ERROR Another error occurred\n";
    close($fh);
    print "已创建示例日志文件: $log_file\n";
}

# 检查日志文件是否存在
unless (-e $log_file) {
    die "日志文件不存在: $log_file\n";
}

# 统计错误次数（匹配多种错误级别）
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

# 输出统计结果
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

# 创建高级解析脚本内容
my $script_content = <<'EOF';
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
EOF

# 将脚本保存到随机命名的文件中
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件: $!";
print $out_fh $script_content;
close($out_fh);

print "\n高级解析脚本已保存到: $random_filename\n";
print "该脚本可以独立运行，用法: perl $random_filename <log_file_path>\n";
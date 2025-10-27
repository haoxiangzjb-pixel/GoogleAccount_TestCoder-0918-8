#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 统计错误次数的脚本
sub count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 打开并读取日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # 查找包含错误关键词的行（如 ERROR, FAIL, EXCEPTION 等）
        if ($line =~ /ERROR|error|Error|FAIL|fail|Fail|EXCEPTION|exception|Exception|CRITICAL|critical|Critical|FATAL|fatal|Fatal/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "日志文件: $log_file\n";
    print "发现的错误数量: $error_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0 .. $#error_lines) {
            print (($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    return $error_count;
}

# 生成随机文件名的函数
sub generate_random_filename {
    my $prefix = shift || "script";
    my $length = shift || 8;
    
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file> [output_file]\n";
    print "示例: $0 application.log\n";
    print "      $0 application.log my_output.pl\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename("log_parser");

print "正在分析日志文件: $log_file\n";
my $error_count = count_errors($log_file);

# 保存统计结果到随机命名的Perl脚本中
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

my $time_str = localtime();
my $output_content = << "EOF";
#!/usr/bin/perl
# 生成的错误统计报告
# 原始日志文件: $log_file
# 错误总数: $error_count
# 生成时间: $time_str

use strict;
use warnings;

sub get_error_count {
    return $error_count;
}

sub print_error_summary {
    print "日志文件 '$log_file' 中发现 $error_count 个错误\\n";
}

# 调用示例
print_error_summary();

# 可以在这里添加更多处理逻辑
EOF

print $out_fh $output_content;
close($out_fh);

print "\n统计结果已保存到: $output_file\n";
print "脚本创建完成！\n";
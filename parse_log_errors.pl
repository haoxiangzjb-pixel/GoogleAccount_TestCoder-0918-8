#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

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

# 解析日志文件并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # 匹配包含错误的行（忽略大小写）
        if ($line =~ /error|exception|fatal|critical/i) {
            # 提取错误类型
            if ($line =~ /(error|exception|fatal|critical)/i) {
                my $error_type = lc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# 主程序
print "Perl日志解析脚本\n";
print "==================\n";

# 获取日志文件路径
my $log_file = shift @ARGV;

if (!$log_file) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 解析日志文件
my %errors = parse_log_file($log_file);

# 显示统计结果
print "错误统计结果:\n";
print "-------------\n";
my $total_errors = 0;
foreach my $error_type (sort keys %errors) {
    print "$error_type: $errors{$error_type}\n";
    $total_errors += $errors{$error_type};
}

print "-------------\n";
print "总错误数: $total_errors\n";

# 生成随机文件名并保存结果
my $random_filename = generate_random_filename();
my $output_path = "./$random_filename";

open(my $out_fh, '>', $output_path) or die "无法创建输出文件 $output_path: $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n\n";

print $out_fh "my \%error_stats = (\n";
foreach my $error_type (sort keys %errors) {
    print $out_fh "    '$error_type' => $errors{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# 总错误数\n";
print $out_fh "my \$total_errors = $total_errors;\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志错误统计结果:\\n\";\n";
print $out_fh "foreach my \$type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
print $out_fh "}\n";
print $out_fh "print \"总错误数: \$total_errors\\n\";\n";

close($out_fh);

print "\n统计结果已保存到: $output_path\n";
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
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
    
    # 查找包含错误关键字的行
    if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed|warning|WARNING|Warning/i) {
        # 提取错误类型
        my ($error_type) = $line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed|warning|WARNING|Warning)/i;
        $error_counts{lc($error_type)}++;
        $total_errors++;
    }
}

close($fh);

# 生成随机文件名
my $output_file = generate_random_filename();

# 创建包含统计信息的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志错误统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 错误统计哈希\n";
print $out_fh "my \%error_stats = (\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# 总错误数\n";
print $out_fh "my \$total_errors = $total_errors;\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件错误统计结果:\\n\";\n";
print $out_fh "for my \$type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
print $out_fh "}\n";
print $out_fh "print \"总错误数: \$total_errors\\n\";\n";

close($out_fh);

print "错误统计已保存到: $output_file\n";
print "总共找到 $total_errors 个错误\n";

# 显示错误统计
print "\n错误类型统计:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}
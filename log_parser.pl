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
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "      $0 /var/log/system.log ERROR\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL';

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开并读取日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    $line_number++;
    # 检查是否包含错误模式
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, {
            number => $line_number,
            content => $line
        };
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "总错误数: $error_count\n";
print "总行数: $line_number\n";
print "\n错误详情:\n";
print "-" x 50 . "\n";

foreach my $error (@error_lines) {
    print "行 $error->{number}: $error->{content}";
}

# 生成随机文件名
my $random_filename = generate_random_filename();

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 统计结果 - 从日志文件 $log_file 生成\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# 错误统计信息\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$total_lines = $line_number;\n";
print $out_fh "my \@error_lines = (\n";

foreach my $error (@error_lines) {
    my $content = $error->{content};
    chomp($content);
    $content =~ s/'/\\'/g; # 转义单引号
    print $out_fh "    { number => $error->{number}, content => '$content' },\n";
}

print $out_fh ");\n\n";
print $out_fh "# 输出统计结果\n";
print $out_fh "print '日志文件: ' . \$log_file . \"\\n\";\n";
print $out_fh "print '错误模式: ' . \$error_pattern . \"\\n\";\n";
print $out_fh "print '总错误数: ' . \$total_errors . \"\\n\";\n";
print $out_fh "print '总行数: ' . \$total_lines . \"\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "print '-' x 50 . \"\\n\";\n";
print $out_fh "foreach my \$error (\@error_lines) {\n";
print $out_fh "    print '行 ' . \$error->{number} . ': ' . \$error->{content} . \"\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\n统计结果已保存到随机命名的文件: $random_filename\n";
print "该文件包含日志解析的详细信息和统计结果。\n";
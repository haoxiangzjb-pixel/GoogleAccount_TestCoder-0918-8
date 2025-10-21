#!/usr/bin/perl
use strict;
use warnings;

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

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误关键词
    if ($line =~ /error|Error|ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 统计警告
    if ($line =~ /warning|Warning|WARNING/i) {
        $warning_count++;
    }
    
    # 统计严重错误
    if ($line =~ /critical|Critical|CRITICAL|fatal|Fatal|FATAL/i) {
        $critical_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_name = generate_random_filename();

# 创建结果文件
open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

# 写入统计结果
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志文件分析结果\n";
print $out_fh "# 原始日志文件: $log_file\n\n";
print $out_fh "# 错误统计\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# 错误详情\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志分析结果:\\n\";\n";
print $out_fh "print \"总错误数: \$error_count\\n\";\n";
print $out_fh "print \"警告数: \$warning_count\\n\";\n";
print $out_fh "print \"严重错误数: \$critical_count\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "foreach my \$line (\\\@error_lines) {\n";
print $out_fh "    print \"\\\$line\\n\";\n";  # 使用 \\\$line 确保生成的代码包含 \$line
print $out_fh "}\n";

close($out_fh);

print "日志分析完成！结果已保存到: $random_name\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";

# 生成随机文件名的函数
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $filename = '';
    
    # 生成8个随机字符
    for (1..8) {
        $filename .= $chars[rand @chars];
    }
    
    # 添加.pl扩展名
    $filename .= '.pl';
    
    # 确保文件名不与现有文件冲突
    while (-e $filename) {
        $filename = '';
        for (1..8) {
            $filename .= $chars[rand @chars];
        }
        $filename .= '.pl';
    }
    
    return $filename;
}
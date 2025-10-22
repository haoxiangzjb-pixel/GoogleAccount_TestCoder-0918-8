#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# 函数：解析日志并统计错误
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计不同类型的日志条目
        if ($line =~ /ERROR|error|Error/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARNING|warning|Warning/i) {
            $warning_count++;
        } elsif ($line =~ /INFO|info|Info/i) {
            $info_count++;
        }
    }
    
    close($fh);
    
    print "日志分析结果:\n";
    print "错误数量: $error_count\n";
    print "警告数量: $warning_count\n";
    print "信息数量: $info_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $error_line (@error_lines) {
            print "  $error_line\n";
        }
    }
    
    return {
        error_count => $error_count,
        warning_count => $warning_count,
        info_count => $info_count,
        error_lines => \@error_lines
    };
}

# 函数：生成包含统计结果的Perl脚本
sub generate_output_script {
    my ($stats, $log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志分析结果\n";
    print $out_fh "# 源日志文件: $log_file\n\n";
    
    print $out_fh "# 统计结果\n";
    print $out_fh "my \$error_count = " . $stats->{error_count} . ";\n";
    print $out_fh "my \$warning_count = " . $stats->{warning_count} . ";\n";
    print $out_fh "my \$info_count = " . $stats->{info_count} . ";\n\n";
    
    print $out_fh "# 错误详情\n";
    print $out_fh "my \@error_lines = (\n";
    foreach my $error_line (@{$stats->{error_lines}}) {
        # 转义引号和反斜杠
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印结果\n";
    print $out_fh "print \"日志分析结果:\\n\";\n";
    print $out_fh "print \"错误数量: \$error_count\\n\";\n";
    print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
    print $out_fh "print \"信息数量: \$info_count\\n\";\n";
    print $out_fh "print \"\\n错误详情:\\n\";\n";
    print $out_fh "foreach my \$error (\@error_lines) {\n";
    print $out_fh "    print \"  \$error\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "\n统计结果已保存到随机命名的文件: $random_filename\n";
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径>\n";
        print "示例: $0 /path/to/your/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志并统计错误
    my $stats = parse_log_and_count_errors($log_file);
    
    if ($stats) {
        # 生成包含统计结果的Perl脚本
        generate_output_script($stats, $log_file);
    }
}

# 运行主程序
main();

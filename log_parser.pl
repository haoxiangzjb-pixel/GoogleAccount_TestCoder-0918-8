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
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误的行（可根据需要修改匹配模式）
        if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            $total_errors++;
            
            # 提取错误类型
            if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)[\s:]/i) {
                # 获取整个匹配的错误类型
                my ($error_type) = $line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/;
                $error_counts{$error_type}++;
            } else {
                # 如果没有特定错误类型，使用通用错误计数
                $error_counts{'Generic Error'}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# 保存结果到随机命名的.pl文件
sub save_results {
    my ($error_counts_ref, $total_errors, $log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 从日志文件 '$log_file' 解析的错误统计结果\n";
    print $out_fh "# 生成时间: " . localtime() . "\n\n";
    
    print $out_fh "# 总错误数: $total_errors\n";
    print $out_fh "my \%error_counts = (\n";
    
    for my $error_type (sort keys %$error_counts_ref) {
        print $out_fh "    '$error_type' => " . $error_counts_ref->{$error_type} . ",\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"从日志文件 '$log_file' 解析的错误统计结果:\\n\";\n";
    print $out_fh "for my \$error_type (sort keys \%error_counts) {\n";
    print $out_fh "    print \"\$error_type: \$error_counts{\$error_type}\\n\";\n";
    print $out_fh "}\n";
    print $out_fh "print \"总错误数: $total_errors\\n\";\n";
    
    close($out_fh);
    
    print "结果已保存到: $random_filename\n";
}

# 主程序
sub main {
    # 如果没有提供日志文件参数，创建一个示例日志文件
    my $log_file = $ARGV[0];
    if (!$log_file) {
        print "未提供日志文件，创建示例日志文件...\n";
        $log_file = "sample.log";
        create_sample_log($log_file);
    }
    
    print "正在解析日志文件: $log_file\n";
    
    my ($error_counts_ref, $total_errors) = parse_log_file($log_file);
    
    if (defined $error_counts_ref) {
        print "解析完成。总错误数: $total_errors\n";
        
        # 显示统计结果
        print "错误类型统计:\n";
        for my $error_type (sort keys %$error_counts_ref) {
            print "$error_type: " . $error_counts_ref->{$error_type} . "\n";
        }
        
        # 保存结果到随机命名的.pl文件
        save_results($error_counts_ref, $total_errors, $log_file);
    }
}

# 创建示例日志文件
sub create_sample_log {
    my ($filename) = @_;
    open(my $fh, '>', $filename) or die "无法创建示例日志文件 '$filename': $!";
    
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARNING Low memory\n";
    print $fh "2023-01-01 10:03:00 ERROR Invalid user input\n";
    print $fh "2023-01-01 10:04:00 FATAL System crash\n";
    print $fh "2023-01-01 10:05:00 ERROR File not found\n";
    print $fh "2023-01-01 10:06:00 INFO User logged in\n";
    print $fh "2023-01-01 10:07:00 CRITICAL Security breach detected\n";
    print $fh "2023-01-01 10:08:00 ERROR Timeout occurred\n";
    print $fh "2023-01-01 10:09:00 ERROR Database connection failed\n";
    
    close($fh);
    print "示例日志文件 '$filename' 创建完成\n";
}

# 运行主程序
main();
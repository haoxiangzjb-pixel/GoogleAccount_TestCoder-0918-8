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

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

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
    
    # 查找包含错误的行（这里假设错误信息包含 'error', 'Error', 'ERROR', 'fail', 'Fail', 'FAIL' 等关键词）
    if ($line =~ /error|fail|critical|warning|exception|fatal/i) {
        # 提取错误类型（这里简单地以整行作为错误类型，实际应用中可能需要更复杂的正则表达式）
        my $error_type = $line;
        
        # 只取错误类型的关键部分作为键
        if ($line =~ /(error|fail|critical|warning|exception|fatal)/i) {
            my $error_keyword = $1;
            $error_counts{$error_keyword}++;
            $total_errors++;
        } else {
            $error_counts{'other'}++;
            $total_errors++;
        }
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
foreach my $error_type (sort keys %error_counts) {
    print "  $error_type: $error_counts{$error_type}\n";
}

# 创建一个解析脚本，可以再次运行以分析日志
my $script_content = <<'SCRIPT_END';
#!/usr/bin/perl
use strict;
use warnings;

# 日志解析脚本
# 用法: perl this_script.pl <日志文件路径>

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
    
    # 查找包含错误的行
    if ($line =~ /error|fail|critical|warning|exception|fatal/i) {
        if ($line =~ /(error|fail|critical|warning|exception|fatal)/i) {
            my $error_keyword = $1;
            $error_counts{$error_keyword}++;
            $total_errors++;
        } else {
            $error_counts{'other'}++;
            $total_errors++;
        }
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
foreach my $error_type (sort keys %error_counts) {
    print "  $error_type: $error_counts{$error_type}\n";
}
SCRIPT_END

# 将脚本内容写入随机命名的文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh $script_content;
close($out_fh);

print "\n解析脚本已保存到: $output_file\n";
print "该脚本可以用来再次分析日志文件\n";
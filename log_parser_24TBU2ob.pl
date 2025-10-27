#!/usr/bin/perl
# 生成的错误统计报告
# 原始日志文件: /workspace/test.log
# 错误总数: 5
# 生成时间: Mon Oct 27 16:06:41 2025

use strict;
use warnings;

sub get_error_count {
    return 5;
}

sub print_error_summary {
    print "日志文件 '/workspace/test.log' 中发现 5 个错误\n";
}

# 调用示例
print_error_summary();

# 可以在这里添加更多处理逻辑

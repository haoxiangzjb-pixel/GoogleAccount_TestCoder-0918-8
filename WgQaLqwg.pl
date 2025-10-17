#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Source log file: /workspace/sample.log
# Generated on: Fri Oct 17 05:39:48 2025

# Total errors found: 5
my $total_errors = 5;

# Error lines found:
my @error_lines = (
    "2023-06-15 10:05:23 ERROR Database connection failed",
    "2023-06-15 10:08:33 ERROR Failed to process request",
    "2023-06-15 10:10:22 CRITICAL System failure detected",
    "2023-06-15 10:11:44 ERROR Exception occurred in module",
    "2023-06-15 10:13:56 FATAL Server shutdown initiated",
);

# Print summary
print "Log analysis complete. Found $total_errors errors in '/workspace/sample.log'\n";
print "Error details:\n";
foreach my $line (2023-06-15 10:05:23 ERROR Database connection failed 2023-06-15 10:08:33 ERROR Failed to process request 2023-06-15 10:10:22 CRITICAL System failure detected 2023-06-15 10:11:44 ERROR Exception occurred in module 2023-06-15 10:13:56 FATAL Server shutdown initiated) {
    print "  $line\n";
}

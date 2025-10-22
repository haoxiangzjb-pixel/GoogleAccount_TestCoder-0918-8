#!/usr/bin/perl
# Log Statistics Generated from: /var/log/syslog
# Generated on: Wed Oct 22 09:09:53 2025

use strict;
use warnings;

# Log Analysis Results
my $total_lines = 10;
my $error_lines = 7;
my $error_percentage = sprintf('%.2f', ($error_lines / $total_lines) * 100) if $total_lines > 0;
$error_percentage = 0 unless $error_percentage;

# Error counts by type
my %error_counts = (
    'error' => 4,
    'fatal' => 1,
    'warning' => 2,
);

# Print results
print "Log Analysis Results\n";
print "==================\n";
print "Total lines processed: $total_lines\n";
print "Lines with errors: $error_lines\n";
print "Error percentage: ${error_percentage}%\n";
print "\nError counts by type:\n";
for my $type (sort keys %error_counts) {
    print "$type: $error_counts{$type}\n";
}

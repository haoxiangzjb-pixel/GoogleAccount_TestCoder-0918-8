#!/usr/bin/perl
use strict;
use warnings;

# Error counts from log file
my %error_counts = (
    '2023-10-22 10:00:25 ERROR Database connection failed' => 1,
    '2023-10-22 10:00:15 ERROR File not found' => 1,
    '2023-10-22 10:00:40 ERROR File not found' => 1,
    '2023-10-22 10:00:35 ERROR Permission denied' => 1,
    '2023-10-22 10:00:05 ERROR Database connection failed' => 1,
);

# Print error statistics
print "Error Statistics:\n";
foreach my $error (keys %error_counts) {
    print "Error: $error - Count: $error_counts{$error}\n";
}

# Total errors
my $total_errors = 0;
foreach my $count (values %error_counts) {
    $total_errors += $count;
}
print "\nTotal Errors: $total_errors\n";

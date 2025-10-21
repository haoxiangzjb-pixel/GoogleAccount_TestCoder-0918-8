#!/usr/bin/perl
use strict;
use warnings;

# Error counts from log file
my %error_counts = (
    'Database connection failed' => 2,
    'File not found' => 2,
    'Permission denied' => 1,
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

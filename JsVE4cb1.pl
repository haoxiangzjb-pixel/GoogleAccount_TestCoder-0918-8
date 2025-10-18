#!/usr/bin/perl
use strict;
use warnings;

# This script was automatically generated to count errors in log files
sub count_errors_in_log {
    my ($log_file) = @_;
    
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Example usage
if (@ARGV == 0) {
    print "Usage: $0 <log_file_path>\n";
    print "This script counts the number of ERROR entries in a log file.\n";
    exit 1;
}

my $log_file = $ARGV[0];
my ($error_count, $error_lines_ref) = count_errors_in_log($log_file);

print "Log file: $log_file\n";
print "Total errors found: $error_count\n";

if (@$error_lines_ref) {
    print "\nError entries:\n";
    foreach my $error_line (@$error_lines_ref) {
        print "$error_line\n";
    }
}

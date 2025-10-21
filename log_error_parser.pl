#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log and count errors by type
sub parse_log_for_errors {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    # Hash to store error counts
    my %error_counts = ();
    
    # Open and read the log file
    open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for error patterns in the line
        if ($line =~ /error|ERROR|Error/i) {
            # Extract just the error message part (after the timestamp and ERROR keyword)
            if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} \w+ (.+)/) {
                my $error_msg = $1;
                # Increment the count for this error
                $error_counts{$error_msg}++;
            } else {
                # If the format doesn't match, use the entire line
                $error_counts{$line}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to save the script with error counts
sub save_script_with_error_counts {
    my ($error_counts_ref, $output_file) = @_;
    
    open(my $fh, '>', $output_file) or die "Cannot create '$output_file': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "use strict;\n";
    print $fh "use warnings;\n\n";
    
    print $fh "# Error counts from log file\n";
    print $fh "my \%error_counts = (\n";
    
    foreach my $error (keys %$error_counts_ref) {
        my $count = $error_counts_ref->{$error};
        # Escape single quotes in the error message
        my $escaped_error = $error;
        $escaped_error =~ s/'/\\'/g;
        print $fh "    '$escaped_error' => $count,\n";
    }
    
    print $fh ");\n\n";
    
    print $fh "# Print error statistics\n";
    print $fh "print \"Error Statistics:\\n\";\n";
    print $fh "foreach my \$error (keys \%error_counts) {\n";
    print $fh "    print \"Error: \$error - Count: \$error_counts{\$error}\\n\";\n";
    print $fh "}\n\n";
    
    print $fh "# Total errors\n";
    print $fh "my \$total_errors = 0;\n";
    print $fh "foreach my \$count (values \%error_counts) {\n";
    print $fh "    \$total_errors += \$count;\n";
    print $fh "}\n";
    print $fh "print \"\\nTotal Errors: \$total_errors\\n\";\n";
    
    close($fh);
    
    print "Script saved to '$output_file'\n";
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [output_directory]\n";
    print "Example: $0 /path/to/logfile.txt /path/to/output/dir\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = $ARGV[1] || ".";  # Default to current directory

# Generate random filename
my $random_filename = generate_random_filename();
my $output_file = "$output_dir/$random_filename";

# Parse log for errors
my %error_counts = parse_log_for_errors($log_file);

# Save the script with error counts
save_script_with_error_counts(\%error_counts, $output_file);

print "Log parsing completed. Results saved to '$output_file'\n";
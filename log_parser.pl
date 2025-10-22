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
    return "log_stats_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    my %error_counts = ();
    my $total_lines = 0;
    my $error_lines = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|warning|critical/i) {
            $error_lines++;
            
            # Extract the specific error type
            if ($line =~ /(error|exception|fatal|critical|warning)/i) {
                my $error_type = lc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_lines, $error_lines);
}

# Main script
print "Log File Parser\n";
print "==============\n";

# Get log file from command line argument or use default
my $log_file = $ARGV[0] || '/var/log/syslog';

if (@ARGV == 0) {
    print "Usage: $0 <log_file_path>\n";
    print "Using default log file: $log_file\n";
    print "To use a different log file, pass it as an argument.\n";
    
    # Create a sample log file for demonstration if it doesn't exist
    unless (-e $log_file) {
        print "Creating a sample log file for demonstration...\n";
        create_sample_log_file($log_file);
    }
}

# Parse the log file
my ($error_counts_ref, $total_lines, $error_lines) = parse_log_file($log_file);

# Generate random filename
my $output_file = generate_random_filename();

# Write the statistics to the random-named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Statistics Generated from: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log Analysis Results\n";
print $out_fh "my \$total_lines = $total_lines;\n";
print $out_fh "my \$error_lines = $error_lines;\n";
print $out_fh "my \$error_percentage = sprintf('%.2f', (\$error_lines / \$total_lines) * 100) if \$total_lines > 0;\n";
print $out_fh "\$error_percentage = 0 unless \$error_percentage;\n\n";

print $out_fh "# Error counts by type\n";
print $out_fh "my \%error_counts = (\n";
foreach my $error_type (sort keys %$error_counts_ref) {
    print $out_fh "    '$error_type' => $error_counts_ref->{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print results\n";
print $out_fh "print \"Log Analysis Results\\n\";\n";
print $out_fh "print \"==================\\n\";\n";
print $out_fh "print \"Total lines processed: \$total_lines\\n\";\n";
print $out_fh "print \"Lines with errors: \$error_lines\\n\";\n";
print $out_fh "print \"Error percentage: \${error_percentage}%\\n\";\n";
print $out_fh "print \"\\nError counts by type:\\n\";\n";
print $out_fh "for my \$type (sort keys \%error_counts) {\n";
print $out_fh "    print \"\$type: \$error_counts{\$type}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Statistics generated and saved to: $output_file\n";
print "Total lines processed: $total_lines\n";
print "Lines with errors: $error_lines\n";
print "Error percentage: " . sprintf('%.2f', ($error_lines / $total_lines) * 100) . "%\n";
print "\nError counts by type:\n";
foreach my $error_type (sort keys %$error_counts_ref) {
    print "$error_type: $error_counts_ref->{$error_type}\n";
}

# Create a sample log file for demonstration
sub create_sample_log_file {
    my ($filename) = @_;
    open(my $fh, '>', $filename) or die "Cannot create sample log file: $!";
    
    print $fh "2023-01-01 10:00:01 INFO Application started\n";
    print $fh "2023-01-01 10:00:02 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:00:03 WARNING Memory usage high\n";
    print $fh "2023-01-01 10:00:04 INFO Processing request\n";
    print $fh "2023-01-01 10:00:05 ERROR Invalid user credentials\n";
    print $fh "2023-01-01 10:00:06 FATAL Server shutdown\n";
    print $fh "2023-01-01 10:00:07 ERROR File not found\n";
    print $fh "2023-01-01 10:00:08 INFO Backup completed\n";
    print $fh "2023-01-01 10:00:09 WARNING Disk space low\n";
    print $fh "2023-01-01 10:00:10 ERROR Timeout occurred\n";
    
    close($fh);
}
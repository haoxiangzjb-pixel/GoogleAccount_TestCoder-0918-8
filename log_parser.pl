#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# Main script
print "Log File Parser - Error Counter\n";
print "===============================\n";

# Get log file path from command line argument or use default
my $log_file = $ARGV[0] || '/var/log/system.log';

# Check if log file exists
unless (-e $log_file) {
    print "Log file '$log_file' does not exist. Creating a sample log file for demonstration...\n";
    
    # Create a sample log file
    open(my $fh, '>', 'sample.log') or die "Could not create sample log file: $!";
    print $fh "2023-06-01 10:00:01 INFO Application started\n";
    print $fh "2023-06-01 10:05:22 ERROR Database connection failed\n";
    print $fh "2023-06-01 10:10:33 INFO User login successful\n";
    print $fh "2023-06-01 10:15:44 ERROR Invalid credentials\n";
    print $fh "2023-06-01 10:20:55 ERROR Database timeout\n";
    print $fh "2023-06-01 10:25:06 WARNING Disk space low\n";
    print $fh "2023-06-01 10:30:17 ERROR Memory allocation failed\n";
    print $fh "2023-06-01 10:35:28 INFO Application shutdown\n";
    close($fh);
    
    $log_file = 'sample.log';
    print "Sample log file 'sample.log' created.\n";
}

print "Parsing log file: $log_file\n";

# Count errors in the log file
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

print "\nTotal errors found: $error_count\n";

if (@error_lines) {
    print "\nError entries:\n";
    print "-" x 50 . "\n";
    foreach my $error_line (@error_lines) {
        print "$error_line\n";
    }
}

# Create a new script with random name that contains the error counting logic
my $random_script_name = generate_random_filename();
print "\nCreating new Perl script with random name: $random_script_name\n";

open(my $new_fh, '>', $random_script_name) or die "Could not create file '$random_script_name': $!";

print $new_fh <<'SCRIPT_CONTENT';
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
SCRIPT_CONTENT

close($new_fh);

print "\nSuccessfully created '$random_script_name' with error counting functionality.\n";
print "You can run it with: perl $random_script_name <log_file_path>\n";
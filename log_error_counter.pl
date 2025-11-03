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

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Initialize error counter
my %error_counts = (
    'ERROR' => 0,
    'FATAL' => 0,
    'WARN' => 0,
    'CRITICAL' => 0,
    'EXCEPTION' => 0
);

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of errors
    $error_counts{'ERROR'}++ if $line =~ /\bERROR\b/i;
    $error_counts{'FATAL'}++ if $line =~ /\bFATAL\b/i;
    $error_counts{'WARN'}++ if $line =~ /\bWARN\b/i;
    $error_counts{'CRITICAL'}++ if $line =~ /\bCRITICAL\b/i;
    $error_counts{'EXCEPTION'}++ if $line =~ /\bEXCEPTION\b/i;
}

close($fh);

# Calculate total errors
my $total_errors = 0;
for my $count (values %error_counts) {
    $total_errors += $count;
}

# Generate random filename
my $random_filename = generate_random_filename();

# Prepare output content
my $output_content = "#!/usr/bin/perl\n";
$output_content .= "# Error statistics from log file: $log_file\n";
$output_content .= "# Generated on: " . localtime() . "\n\n";
$output_content .= "# Error counts:\n";
for my $error_type (keys %error_counts) {
    $output_content .= "# $error_type: $error_counts{$error_type}\n";
}
$output_content .= "# Total errors: $total_errors\n\n";

# Add a function to display the statistics
$output_content .= "sub show_error_stats {\n";
$output_content .= "    print \"Error Statistics:\\n\";\n";
$output_content .= "    print \"--------------\\n\";\n";
for my $error_type (keys %error_counts) {
    $output_content .= "    print \"$error_type: $error_counts{$error_type}\\n\";\n";
}
$output_content .= "    print \"Total errors: $total_errors\\n\";\n";
$output_content .= "}\n\n";
$output_content .= "# Call the function to show stats\n";
$output_content .= "show_error_stats();\n";

# Write the output to the random-named file
open(my $out_fh, '>', $random_filename) or die "Cannot create '$random_filename': $!";
print $out_fh $output_content;
close($out_fh);

print "Error statistics from '$log_file' have been saved to '$random_filename'\n";
print "Summary:\n";
for my $error_type (keys %error_counts) {
    print "  $error_type: $error_counts{$error_type}\n";
}
print "  Total: $total_errors\n";
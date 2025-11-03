#!/usr/bin/perl
use strict;
use warnings;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.txt';
}

# Sample text for word counting
my $text = "The quick brown fox jumps over the lazy dog. The dog was sleeping under the tree. The fox was very quick and agile.";

# Hash to store word counts
my %word_count;

# Split text into words and count them
my @words = split(/\s+/, $text);
foreach my $word (@words) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;
    $word = lc($word);
    
    # Skip empty strings
    next if $word eq '';
    
    # Increment count for this word
    $word_count{$word}++;
}

# Generate a random filename
my $random_filename = generate_random_filename();

# Open file for writing
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";

# Write word counts to the file
print $fh "Word Count Results:\n";
print $fh "=" x 20 . "\n";
for my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counts have been saved to: $random_filename\n";

# Also print to console for verification
print "\nWord counts (console output):\n";
print "=" x 30 . "\n";
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}
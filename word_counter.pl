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

# Function to count words in text
sub count_words {
    my ($text) = @_;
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
    
    return %word_count;
}

# Get text input - either from a file provided as argument or from stdin
my $text;
if (@ARGV) {
    # Read from file
    my $input_file = $ARGV[0];
    open(my $fh, '<', $input_file) or die "Could not open file '$input_file' $!";
    $text = do { local $/; <$fh> };
    close($fh);
} else {
    # Read from stdin
    print "Enter text to count words (press Ctrl+D when finished):\n";
    $text = do { local $/; <STDIN> };
    
    # If no text was provided via stdin, use a default sample text
    if (!$text || $text eq '') {
        $text = "The quick brown fox jumps over the lazy dog. The dog was sleeping under the tree. The fox was very quick and agile. This is a sample text to demonstrate word counting functionality in Perl using hashes.";
    }
}

# Count the words
my %word_count = count_words($text);

# Generate a random filename
my $random_filename = generate_random_filename();

# Open file for writing
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";

# Write word counts to the file
print $fh "Word Count Results:\n";
print $fh "====================\n";
for my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counts have been saved to: $random_filename\n";

# Also print top 10 most frequent words to console for verification
print "\nTop 10 most frequent words:\n";
print "=" x 25 . "\n";
my $count = 0;
for my $word (sort { $word_count{$b} <=> $word_count{$a} } keys %word_count) {
    printf "%-15s: %d\n", $word, $word_count{$word};
    $count++;
    last if $count >= 10;  # Show only top 10
}
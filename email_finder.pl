#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in input text using a regular expression

my $text = "Contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe\@test.net";

# Regular expression to match email addresses
my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# If you want to read from a file instead, uncomment the following lines:
# open(my $fh, '<', 'input.txt') or die "Could not open file 'input.txt' $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# my @file_emails = $content =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;
# print "\nEmails from file:\n";
# foreach my $email (@file_emails) {
#     print "$email\n";
# }
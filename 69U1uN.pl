#!/usr/bin/perl
use strict;
use warnings;

# Sample text to search for emails
my $text = "Contact us at support\@example.com or sales\@company.org for more information.";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;

# Print found emails
foreach my $email (@emails) {
    print "Found email: $email\n";
}
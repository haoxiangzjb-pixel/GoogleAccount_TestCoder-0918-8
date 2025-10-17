#!/usr/bin/perl
use strict;
use warnings;

# Пример текста с email-адресами
my $text = 'Contact us at admin@example.com or support@test.org for more info. Also reachable at user.name+tag@domain.co.uk';

# Регулярное выражение для поиска email
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

# Вывод найденных email-адресов
if (@emails) {
    print "Found emails: " . join(", ", @emails) . "\n";
} else {
    print "No emails found.\n";
}
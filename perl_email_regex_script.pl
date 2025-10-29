#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска email-адресов
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Регулярное выражение для поиска email-адресов
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

# Вывод найденных email-адресов
print "Found emails: " . join(", ", @emails) . "\n";

# Сохранение найденных email-адресов в переменную для дальнейшего использования
my $email_output = join(", ", @emails);

# Запись результата в файл со случайным именем
my $random_filename = "found_emails_" . int(rand(100000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: $email_output\n";
close($fh);

print "Results saved to: $random_filename\n";
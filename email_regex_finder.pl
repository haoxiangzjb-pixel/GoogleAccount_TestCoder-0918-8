#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
# Это регулярное выражение соответствует большинству стандартных email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста для поиска email-адресов
my $text = "Контактные данные: john.doe\@example.com, jane.smith\@test.org, invalid-email и admin\@site.net";

# Поиск и вывод найденных email-адресов
my @emails = $text =~ /$email_regex/g;
print "Найденные email-адреса:\n";
foreach my $email (@emails) {
    print " - $email\n";
}

# Функция для поиска email-адресов в строке
sub find_emails {
    my ($input_text) = @_;
    my @found_emails = $input_text =~ /$email_regex/g;
    return @found_emails;
}

# Пример использования функции
my $sample_text = "Пожалуйста, свяжитесь с нами по адресу support\@company.com или info\@business.net";
my @found = find_emails($sample_text);
print "\nEmail-адреса в образце текста:\n";
foreach my $email (@found) {
    print " - $email\n";
}
#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1..10);

# Manipular el array: invertir y luego barajar
@array = reverse @array;
@array = shuffle @array;

# Generar un nombre de archivo aleatorio
my $filename = 'output_' . int(rand(10000)) . '.txt';

# Guardar el array manipulado en el archivo
open(my $fh, '>', $filename) or die "No se pudo abrir el archivo '$filename': $!";
print $fh "Array manipulado:\n";
print $fh join(", ", @array) . "\n";
close($fh);

print "Array guardado en: $filename\n";
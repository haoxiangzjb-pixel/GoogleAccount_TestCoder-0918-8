#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1..10);

print "Array original: @array\n";

# Manipular el array: invertirlo
@array = reverse @array;
print "Array invertido: @array\n";

# Manipular el array: ordenarlo
@array = sort { $a <=> $b } @array;
print "Array ordenado: @array\n";

# Manipular el array: barajarlo
@array = shuffle @array;
print "Array barajado: @array\n";

# Generar un nombre de archivo aleatorio
my $random_name = "array_output_" . int(rand(10000)) . ".txt";
print "Guardando en: $random_name\n";

# Abrir el archivo para escribir
open my $fh, '>', $random_name or die "No se pudo abrir el archivo '$random_name': $!";

# Escribir el array en el archivo
print $fh "Array final: @array\n";

# Cerrar el archivo
close $fh;

print "Archivo guardado exitosamente.\n";
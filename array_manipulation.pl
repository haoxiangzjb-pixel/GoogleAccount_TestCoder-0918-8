#!/usr/bin/perl
use strict;
use warnings;

# Crear un array inicial
my @array = (1, 2, 3, 4, 5);
print "Array original: @array\n";

# Manipular el array: agregar elementos
push @array, 6, 7, 8;
print "Después de agregar elementos: @array\n";

# Eliminar el primer elemento
shift @array;
print "Después de eliminar el primer elemento: @array\n";

# Ordenar el array en orden descendente
@array = sort { $b <=> $a } @array;
print "Array ordenado descendentemente: @array\n";

# Calcular la suma de los elementos
my $suma = 0;
$suma += $_ for @array;
print "Suma de los elementos: $suma\n";

# Generar un nombre de archivo aleatorio
my $nombre_aleatorio = "archivo_" . int(rand(100000)) . ".txt";

# Guardar el array en el archivo
open(my $fh, '>', $nombre_aleatorio) or die "No se pudo abrir el archivo $nombre_aleatorio: $!";
foreach my $elemento (@array) {
    print $fh "$elemento\n";
}
close($fh);

print "\nArray guardado en el archivo: $nombre_aleatorio\n";

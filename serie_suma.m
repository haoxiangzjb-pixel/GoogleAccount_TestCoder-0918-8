% Bucle en MATLAB que calcula la suma de una serie
% y guarda el resultado en un archivo con nombre aleatorio

% Definir el número de términos de la serie
n = 100;

% Calcular la suma de la serie (por ejemplo, serie de 1/i^2)
suma = 0;
for i = 1:n
    suma = suma + 1/(i^2);
end

% Generar un nombre de archivo aleatorio
nombre_archivo = ['resultado_', num2str(randi(10000)), '.txt'];

% Guardar el resultado en el archivo
fid = fopen(nombre_archivo, 'w');
fprintf(fid, 'La suma de la serie es: %f\n', suma);
fclose(fid);

fprintf('Resultado guardado en %s\n', nombre_archivo);
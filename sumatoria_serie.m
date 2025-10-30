% Archivo generado: sumatoria_serie.m
% Este archivo contiene un bucle en MATLAB que calcula la suma de una serie

% Definir el número de términos de la serie
n = 100;

% Inicializar la variable para la suma
suma = 0;

% Bucle para calcular la suma de la serie
for i = 1:n
    suma = suma + 1/(i^2);  % Ejemplo: serie de 1/i^2
end

% Mostrar el resultado
fprintf('La suma de la serie es: %f\n', suma);

% Guardar el resultado en una variable
resultado = suma;
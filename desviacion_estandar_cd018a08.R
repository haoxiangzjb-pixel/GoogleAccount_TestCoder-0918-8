calcular_desviacion_estandar <- function(x) {
  # Validar que la entrada sea un vector numérico
  if (!is.numeric(x)) {
    stop("La entrada debe ser un vector numérico")
  }
  
  # Eliminar valores NA si los hay
  x <- x[!is.na(x)]
  
  # Verificar que haya al menos 2 elementos
  if (length(x) < 2) {
    stop("Se necesitan al menos 2 valores para calcular la desviación estándar")
  }
  
  # Calcular la media
  media <- mean(x)
  
  # Calcular la suma de cuadrados de las diferencias con la media
  suma_cuadrados <- sum((x - media)^2)
  
  # Calcular la varianza muestral (dividiendo por n-1)
  varianza <- suma_cuadrados / (length(x) - 1)
  
  # Calcular la desviación estándar (raíz cuadrada de la varianza)
  desviacion <- sqrt(varianza)
  
  return(desviacion)
}

# Ejemplo de uso:
# datos <- c(10, 15, 20, 25, 30)
# resultado <- calcular_desviacion_estandar(datos)
# print(resultado)

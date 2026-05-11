# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(vector) {
  if (!is.numeric(vector)) {
    stop("El argumento debe ser un vector numérico")
  }
  if (length(vector) < 2) {
    stop("Se necesitan al menos 2 elementos para calcular la desviación estándar")
  }
  
  n <- length(vector)
  media <- sum(vector) / n
  varianza <- sum((vector - media)^2) / (n - 1)
  desviacion <- sqrt(varianza)
  
  return(desviacion)
}

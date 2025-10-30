# Función para calcular la desviación estándar
calcular_desviacion <- function(datos) {
  if (!is.numeric(datos)) {
    stop("El vector debe contener solo valores numéricos.")
  }
  if (length(datos) == 0) {
    stop("El vector no puede estar vacío.")
  }
  
  media <- mean(datos)
  varianza <- sum((datos - media)^2) / (length(datos) - 1)
  desviacion <- sqrt(varianza)
  
  return(desviacion)
}
# Usa una imagen base
FROM alpine:latest

# Crea un volumen
VOLUME ["/myvolume"]

# Comando por defecto
CMD ["sh"]
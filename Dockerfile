FROM minio/minio:latest

# Crea el directorio para los datos
RUN mkdir -p /data

# Puerto API MinIO
EXPOSE 9000
# Puerto consola de administración
EXPOSE 9090

# Comando para iniciar MinIO
CMD ["server", "/data", "--console-address", ":9090"]

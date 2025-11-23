# Imagen base ligera
FROM nginx:alpine

# Remueve configuración por defecto (opcional)
RUN rm -rf /usr/share/nginx/html/*

# Copia solo index.html al directorio correcto
COPY index.html /usr/share/nginx/html/

# Expone el puerto 80
EXPOSE 80

# Comando por defecto de nginx
CMD ["nginx", "-g", "daemon off;"]
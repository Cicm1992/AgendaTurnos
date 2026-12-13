
# Proyecto: AgendaTurnos
# Asignatura: DevOps - Semana 8
# Servidor web Nginx mediante Docker

# Utilizar una imagen oficial y ligera de Nginx
FROM nginx:alpine

# Eliminar los archivos predeterminados de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar los archivos del portal web
COPY src/ /usr/share/nginx/html/

# Exponer el puerto interno del servidor
EXPOSE 80

# Iniciar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]

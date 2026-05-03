# Etapa de construcción (Build)
FROM node:22-alpine AS build

WORKDIR /app

# Copiar archivos de dependencias
COPY frontend/package*.json ./
RUN npm install

# Copiar el resto del código y construir
COPY frontend/ .
RUN npm run build

# Etapa de producción (Nginx)
FROM nginx:stable-alpine

# Copiar los archivos construidos desde la etapa anterior
# Vite por defecto construye en la carpeta 'build' según tu vite.config.js
COPY --from=build /app/build /usr/share/nginx/html

# Configuración básica de Nginx para manejar rutas de React (SPA)
RUN echo 'server { \
    listen 80; \
    location / { \
        root /usr/share/nginx/html; \
        index index.html index.htm; \
        try_files $uri $uri/ /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

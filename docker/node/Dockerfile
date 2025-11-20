FROM node:22

WORKDIR /var/www/html

# Copiar el proyecto completo (frontend dentro de Laravel)
COPY ./src /var/www/html

# Instalar dependencias
RUN npm install

# Exponer puerto del servidor Vite
EXPOSE 5173

# Comando por defecto para ejecutar ambos (Laravel Mix / Vite)
CMD ["npm", "run", "dev"]

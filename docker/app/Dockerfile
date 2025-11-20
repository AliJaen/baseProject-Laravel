# Etapa base con PHP
FROM php:8.3-fpm

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    git curl zip unzip supervisor libpng-dev libjpeg-dev libfreetype6-dev libonig-dev libxml2-dev libzip-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath gd zip

# Instalar Composer 2
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Instalar Node.js 22 (usando NodeSource)
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && apt-get install -y nodejs

# Crear directorio de trabajo
WORKDIR /var/www/html

# Copiar código fuente
COPY ./src /var/www/html

# Instalar dependencias PHP y Node
RUN composer install --no-interaction --prefer-dist \
    && npm install

# Configurar permisos
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

# Copiar configuración de supervisord
# Descomentar en caso de que composer no gestione ambos servidores
# COPY ./docker/app/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Exponer puertos
EXPOSE 8080 5173

# Comando por defecto
CMD ["composer", "run", "dev"]
# Intercambiar comando en caso de que composer no gestione ambos servidores
# CMD ["/usr/bin/supervisord"]
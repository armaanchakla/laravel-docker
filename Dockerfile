FROM php:8.2-fpm

WORKDIR /var/www/html

# install extensions
RUN apt-get update && apt-get install -y \
    git \
    curl \
    unzip \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd

# install composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# copy custom php.ini
COPY docker/php/php.ini /usr/local/etc/php/

# Permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

CMD ["php-fpm"]

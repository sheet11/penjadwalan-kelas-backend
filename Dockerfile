FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    git unzip curl libpng-dev

RUN docker-php-ext-install pdo_mysql

WORKDIR /var/www
COPY . .

CMD ["php-fpm"]

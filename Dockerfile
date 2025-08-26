
FROM php:8.2-apache

# Enable Apache modules
RUN a2enmod mpm_prefork rewrite

# Set correct permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Copy your app
COPY . /var/www/html

# Copy only the virtual host config
COPY my-apache-config.conf /etc/apache2/sites-available/000-default.conf

RUN docker-php-ext-install mysqli

FROM php:8.4-fpm

#Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && rm -rf /var/lib/apt/lists/*

#Install PHP extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd zip pdo pdo_mysql

#Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

#Set working directory
WORKDIR /var/www

# Configure git to treat this directory as safe
RUN git config --global --add safe.directory /var/www

# Copy only composer files to leverage Docker cache (composer.lock might not exist yet)
COPY composer.json ./

# Install PHP dependencies
RUN composer install --no-interaction --optimize-autoloader

# Copy the rest of the application code
COPY . .

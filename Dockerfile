FROM php:8.5-cli
WORKDIR /app
COPY . /app

# Initialize and seed SQLite database at build time
RUN php -r "require 'src/db.php'; db()->exec(file_get_contents('database/schema.sql'));" \
    && php database/seed.php \
    && php database/seed-users.php

EXPOSE 10000
CMD ["php", "-S", "0.0.0.0:10000", "-t", "public"]
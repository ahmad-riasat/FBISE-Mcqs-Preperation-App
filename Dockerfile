FROM php:8.5-cli
WORKDIR /app
COPY . /app

# Initialize and seed SQLite database at build time
RUN php -r "require 'src/db.php'; db()->exec(file_get_contents('database/schema.sql'));" \
    && php database/seed.php \
    && php database/seed-users.php

ENV PORT=80

EXPOSE 80

CMD ["sh", "-c", "php -S 0.0.0.0:${PORT:-80} -t public"]

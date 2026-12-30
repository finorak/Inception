#!/bin/sh

# The way to run the script:
#   - Load secrets injected inside /run/secrets
#   - Creat config based on secrets
#   - run server (?)

#TODO: Add a guard so that wordpress doesn't always redoanload or reinstall
ROOT_PASSWORD=$(cat /run/secrets/db_password)
MARIADB_PORT=$(cat /run/secrets/db_host)
ADMIN_MAIL=$(cat /run/secrets/user_mail)
USER_PASSWORD=$(cat /run/secrets/db_password)
DB_USER_EMAIL=$(cat /run/secrets/db_user_email)

WORDPRESS_SITE_PATH=/var/www/wordpress

mkdir -p "$WORDPRESS_SITE_PATH"
cd "$WORDPRESS_SITE_PATH"

# Download wordpress
if [ ! -f wp-load.php ]; then
  wp core download \
    --locale=en_US \
    --path="$WORDPRESS_SITE_PATH" \
    --allow-root
fi

# Creating config
if [ ! -f wp-config.php ]; then
  wp config create \
    --dbname=$DB_NAME \
    --dbuser=$MYSQL_USER \
    --dbpass=$ROOT_PASSWORD \
    --dbhost=mariadb:$MARIADB_PORT \
    --path="$WORDPRESS_SITE_PATH" \
    --allow-root
fi

wp config set "WP_REDIS_HOST" redis --allow-root
wp config set "WP_REDIS_PORT" 6379 --allow-root
wp config set "WP_CACHE" true --allow-root

# Install wordpress
if ! wp core is-installed --path="$WORDPRESS_SITE_PATH" --allow-root 2>/dev/null; then
  wp core install \
    --url="$DOMAIN_NAME" \
    --title=Inception \
    --admin_user="$MYSQL_USER" \
    --admin_password="$ROOT_PASSWORD" \
    --admin_email=$ADMIN_MAIL \
    --path="$WORDPRESS_SITE_PATH" \
    --skip-email \
    --allow-root
fi

# Creat second user (optional but just for the love of the game I created it)
if ! wp user get "$DB_USER" --path="$WORDPRESS_SITE_PATH" --allow-root 2>/dev/null; then
  wp user create "$DB_USER" "$DB_USER_EMAIL" \
    --role=author \
    --user_pass="$USER_PASSWORD" \
    --allow-root
fi

if [ ! -f "$WORDPRESS_SITE_PATH/adminer.php" ]; then
  wget "http://www.adminer.org/latest.php" -O "$WORDPRESS_SITE_PATH/adminer.php"
fi
# chmod 755 "$WORDPRESS_SITE_PATH/adminer.php"

if ! wp plugin is-installed redis-cache --path="$WORDPRESS_SITE_PATH" --allow-root 2>/dev/null; then
  wp plugin install redis-cache --path="$WORDPRESS_SITE_PATH" --activate --allow-root
fi

wp redis enable --allow-root

chown -R nobody:nobody "$WORDPRESS_SITE_PATH"
# Wordpress couldn't update the databse before adding
# this line, so here it is

exec php-fpm85 -F

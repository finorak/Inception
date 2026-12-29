#!/bin/sh

# The way to run the script:
#   - Load secrets injected inside /run/secrets
#   - Creat config based on secrets
#   - run server (?)

#TODO: Add a guard so that wordpress doesn't always redoanload or reinstall
set -e
ROOT_PASSWORD=$(cat /run/secrets/db_password)
MARIADB_PORT=$(cat /run/secrets/db_host)
USER_MAIL=$(cat /run/secrets/user_mail)

WORDPRESS_SITE_PATH=/var/www/wordpress

mkdir -p "$WORDPRESS_SITE_PATH"
cd "$WORDPRESS_SITE_PATH"

if [ ! -e wp-config.php ]; then
  # Downloading wordpress
  wp core download \
    --locale=en_US \
    --path=$WORDPRESS_SITE_PATH \
    --allow-root

  counter=0
  until [ $counter -gt 5 && ! wp core is-installed ]; do
    sleep 1
    ( (counter++) )
  done
  # Creating config
  wp config create \
    --dbname=$DB_NAME \
    --dbuser=$MYSQL_USER \
    --dbpass=$ROOT_PASSWORD \
    --dbhost=mariadb:$MARIADB_PORT \
    --path=$WORDPRESS_SITE_PATH \
    --allow-root

  # Installing the downloaded version of wordpress
  wp core install \
    --url=$DOMAIN_NAME \
    --title=Inception \
    --admin_user=$MYSQL_USER \
    --admin_password=$ROOT_PASSWORD \
    --admin_email=$USER_MAIL \
    --path=$WORDPRESS_SITE_PATH \
    --skip-email \
    --allow-root
fi

exec php-fpm85 -F

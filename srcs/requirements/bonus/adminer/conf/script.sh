#!/bin/sh

WORDPRESS_SITE_PATH="/var/www/wordpress"

if [ ! -f "$WORDPRESS_SITE_PATH/adminer.php" ]; then
  wget "http://www.adminer.org/latest.php" -O "$WORDPRESS_SITE_PATH/adminer.php"
fi

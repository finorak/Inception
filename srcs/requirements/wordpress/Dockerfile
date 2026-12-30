FROM alpine:3.24

# Installing dependencies
RUN apk add --no-cache \
    php85 php85-cli php85-fpm php85-phar \
    php85-tokenizer php85-ctype php85-session \
    php85-mysqli php85-pdo_mysql \
    php85-mbstring php85-curl php85-openssl \
    php85-xml php85-dom php85-simplexml php85-xmlreader \
    php85-gd php85-exif php85-fileinfo \
    php85-iconv php85-intl php85-sodium \
    php85-zip curl wget mariadb-client

RUN curl -fsSL https://packages.redis.io/redis-cli/install.sh | sh
# Installing wp-cli
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

COPY ./conf/script.sh /usr/local/bin/
COPY ./conf/www.conf /etc/php85/php-fpm.d/
RUN chmod +x /usr/local/bin/script.sh

EXPOSE 9000

CMD ["/usr/local/bin/script.sh"]

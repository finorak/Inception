FROM alpine:3.24


RUN apk add --no-cache \
	mariadb mariadb-client

COPY ./tools/script.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/script.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/script.sh"]

FROM alpine:3.24

COPY ./tools/script.sh /usr/local/bin/

RUN apk add --no-cache \
	mariadb mariadb-client \
	&& chmod +x /usr/local/bin/script.sh

ENTRYPOINT ["script.sh"]

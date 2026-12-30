FROM alpine:3.24

RUN apk add --no-cache redis

COPY ./conf/script.sh /usr/local/bin/
COPY ./conf/redis.conf /etc/

RUN chmod +x /usr/local/bin/script.sh

EXPOSE 6379

CMD ["/usr/local/bin/script.sh"]

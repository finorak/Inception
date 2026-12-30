FROM alpine:3.24

RUN apk add --no-cache \
    libc6-compat curl

COPY ./conf/script.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/script.sh

EXPOSE 3000

CMD ["/usr/local/bin/script.sh"]

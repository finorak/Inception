FROM alpine:3.24

RUN apk add --no-cache vsftpd

COPY ./conf/vsftpd.conf /etc/vsftpd/vsftpd.conf

COPY ./conf/script.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/script.sh

CMD ["/usr/local/bin/script.sh"]

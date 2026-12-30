FROM alpine:3.24


COPY ./conf/script.sh /usr/local/bin/
COPY ./conf/backup_script.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/script.sh
RUN chmod +x /usr/local/bin/backup_script.sh

CMD ["/usr/local/bin/script.sh"]

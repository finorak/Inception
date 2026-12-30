#!/bin/sh

set -e

PASSWORD=$(cat /run/secrets/ftp_password)

mkdir -p /home/ftpuser/ftp/files
chown nobody:nogroup /home/ftpuser/ftp
chmod a-w /home/ftpuser/ftp
if ! grep -q "^$FTP_USER" /etc/passwd 2>/dev/null; then
  adduser -D -g "$FTP_USER" "$FTP_USER"
  echo "$FTP_USER:$PASSWORD" | chpasswd
fi
chown "$FTP_USER":"$FTP_USER" /home/ftpuser/ftp/files

exec vsftpd /etc/vsftpd/vsftpd.conf

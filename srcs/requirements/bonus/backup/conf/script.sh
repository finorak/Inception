#!/bin/sh

set -e

echo "@reboot /bin/sh /usr/local/bin/backup_script.sh" >>/etc/crontabs/root

crond -l 2 -f

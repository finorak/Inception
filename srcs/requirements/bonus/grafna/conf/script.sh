#!/bin/sh

# INSTALLING GRAFNA START
curl -L -O https://dl.grafana.com/oss/release/grafana-7.4.1.linux-amd64.tar.gz
tar -zxvf grafana-7.4.1.linux-amd64.tar.gz
rm -rf grafana-7.4.1.linux-amd64.tar.gz
if ! grep "^$GRAFNA_USER" 2>/dev/null; then
  adduser -D -g "$GRAFNA_USER:$GRAFNA_USER"
fi
# INSTALLING GRAFNA END
./grafana-7.4.1/bin/grafana-server web

#!/bin/sh

while true; do
  current_time=$(
    date +%Y-%m-%d_%H-%M-%S
  )
  path="inception_db-$current_time"
  mkdir -p "/var/backup_dir/$path"
  cp -r /var/data/. "/var/backup_dir/$path"
  sleep 3600
done

#!/bin/bash
set -e

chown root:root /usr/bin/sudo
chmod 4755 /usr/bin/sudo

mkdir -p /home/ubuntu/.ssh
while [ ! -f /shared_ssh/id_ed25519.pub ]; do
  sleep 1
done

cp /shared_ssh/id_ed25519.pub /home/ubuntu/.ssh/authorized_keys
chown -R ubuntu:ubuntu /home/ubuntu
chmod 700 /home/ubuntu/.ssh
chmod 600 /home/ubuntu/.ssh/authorized_keys

service ssh start
exec sleep infinity
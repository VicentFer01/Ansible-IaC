#!/bin/bash
set -e

mkdir -p /home/ubuntu/.ssh
chmod 700 /home/ubuntu/.ssh

# Esperar a que master genere la clave pública en el volumen compartido
while [ ! -f /shared_ssh/id_ed25519.pub ]; do
  sleep 1
done

cp /shared_ssh/id_ed25519.pub /home/ubuntu/.ssh/authorized_keys
chmod 600 /home/ubuntu/.ssh/authorized_keys
chown -R ubuntu:ubuntu /home/ubuntu/.ssh

exec /usr/sbin/sshd -D

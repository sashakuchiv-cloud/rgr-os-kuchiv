#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
dir=nginx-conf/certs
mkdir -p "$dir"
if [ -e "$dir/oleksandra-kuchiv.local.key" ] || [ -e "$dir/oleksandra-kuchiv.local.crt" ]; then
  echo 'Certificate or key already exists; leaving both unchanged'
  exit 0
fi
umask 077
openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
  -keyout "$dir/oleksandra-kuchiv.local.key" -out "$dir/oleksandra-kuchiv.local.crt" \
  -subj '/CN=oleksandra-kuchiv.local' \
  -addext 'subjectAltName=DNS:oleksandra-kuchiv.local,DNS:www.oleksandra-kuchiv.local,IP:10.77.0.10'
chmod 600 "$dir/oleksandra-kuchiv.local.key"
echo 'Created a self-signed certificate; it is not trusted by browsers by default'

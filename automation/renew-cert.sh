#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
cert=nginx-conf/certs/oleksandra-kuchiv.local.crt
key=nginx-conf/certs/oleksandra-kuchiv.local.key
if openssl x509 -checkend 2592000 -noout -in "$cert"; then
  echo "Certificate has at least 30 days remaining"
  exit 0
fi
stamp=$(date -u +%Y%m%dT%H%M%SZ)
mkdir -p nginx-conf/certs/backups
cp -p "$cert" "nginx-conf/certs/backups/$stamp.crt"
cp -p "$key" "nginx-conf/certs/backups/$stamp.key"
openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
  -keyout "${key}.new" -out "${cert}.new" \
  -subj '/CN=oleksandra-kuchiv.local' \
  -addext 'subjectAltName=DNS:oleksandra-kuchiv.local,DNS:www.oleksandra-kuchiv.local,IP:10.77.0.10'
chmod 600 "${key}.new"
mv "${key}.new" "$key"
mv "${cert}.new" "$cert"
docker compose exec -T webserver nginx -s reload
echo "Certificate renewed; previous pair saved under backups/$stamp"

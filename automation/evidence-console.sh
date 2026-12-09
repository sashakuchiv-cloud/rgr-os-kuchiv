#!/usr/bin/env bash
set -u
cd /home/rgr/wordpress-rgr
{
  printf '\033[2J\033[H'
  printf 'RGR / Ubuntu VM / verified live state\n\n'
  printf '$ hostname; hostname -I\n'
  hostname
  hostname -I
  printf '\n$ docker --version; docker compose version\n'
  docker --version
  docker compose version
  printf '\n$ docker compose ps\n'
  docker compose ps
  printf '\n%s\n' '$ curl -k -L -o /dev/null -w "HTTP_CODE / URL" https://oleksandra-kuchiv.local/'
  curl -k -sS -L --max-time 90 -o /dev/null -w 'HTTP %{http_code}; URL %{url_effective}\n' 'https://oleksandra-kuchiv.local/'
  printf '\n$ openssl x509 -noout -subject -enddate\n'
  openssl x509 -in nginx-conf/certs/oleksandra-kuchiv.local.crt -noout -subject -enddate
  printf '\n$ systemctl is-active rgr-cert-renew.timer\n'
  systemctl is-active rgr-cert-renew.timer
} > /dev/tty1 2>&1

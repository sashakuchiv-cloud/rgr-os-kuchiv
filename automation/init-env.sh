#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [ -e .env ]; then
  echo '.env already exists; leaving it unchanged'
  exit 0
fi
root_password=$(openssl rand -hex 24)
user_password=$(openssl rand -hex 24)
umask 077
cat > .env <<EOF
MYSQL_DATABASE=rgr_wordpress
MYSQL_USER=rgr_wp
MYSQL_PASSWORD=$user_password
MYSQL_ROOT_PASSWORD=$root_password
EOF
echo 'Created .env with unique random database passwords'

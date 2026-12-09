#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
container=$(docker compose ps -q wordpress)
if [ -z "$container" ]; then
  echo 'WordPress container is not running' >&2
  exit 1
fi
docker cp "$HOME/.rgr-admin-password" "$container:/tmp/rgr-admin-password" >/dev/null
docker cp automation/install-site.php "$container:/tmp/install-site.php" >/dev/null
cleanup() {
  docker exec "$container" rm -f /tmp/rgr-admin-password /tmp/install-site.php >/dev/null 2>&1 || true
}
trap cleanup EXIT
docker exec "$container" php -l /tmp/install-site.php
docker exec "$container" php /tmp/install-site.php

#!/usr/bin/env bash
set -euo pipefail
line='127.0.0.1 oleksandra-kuchiv.local www.oleksandra-kuchiv.local'
if ! grep -Fqx "$line" /etc/hosts; then printf '%s\n' "$line" >> /etc/hosts; fi
install -m 0644 /home/rgr/wordpress-rgr/automation/rgr-cert-renew.service /etc/systemd/system/rgr-cert-renew.service
install -m 0644 /home/rgr/wordpress-rgr/automation/rgr-cert-renew.timer /etc/systemd/system/rgr-cert-renew.timer
systemctl daemon-reload
systemctl enable --now rgr-cert-renew.timer
systemctl list-timers --all rgr-cert-renew.timer --no-pager

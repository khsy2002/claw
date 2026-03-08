#!/usr/bin/env bash
set -euo pipefail

SERVICE="vncserver@:1.service"

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

echo "[VNC] Restarting root VNC session (:1 / 5901)..."
systemctl restart "$SERVICE"
sleep 2

echo
systemctl --no-pager -l --full status "$SERVICE" | sed -n '1,30p'

echo
ps -ef | grep -E 'Xtightvnc :1|xfce4-session|xfwm4|xfdesktop|xfce4-panel' | grep -v grep || true

echo
printf 'Done. Reconnect to root VNC on :1 (port 5901).\n'

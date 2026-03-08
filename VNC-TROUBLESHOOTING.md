# VNC Troubleshooting

## Root VNC blank screen

If **root VNC** connects successfully but shows a **blank / empty screen**, the most likely cause is:

- the old VNC session is still alive,
- XFCE processes are present,
- but the desktop session is stale / not repainting.

This happened on:
- root VNC display: `:1`
- root VNC port: `5901`

## Fast fix

```bash
systemctl restart vncserver@:1.service
```

Or use the helper script:

```bash
bash /root/.openclaw/workspace/scripts/restart-root-vnc.sh
```

## Expected root VNC mapping

- `root` → `:1` → `5901`
- `kcmiyho` → `:2` → `5902`

## Symptoms that indicate a stale root VNC session

- VNC authentication succeeds
- connection opens normally
- screen is blank / black / empty
- `Xtightvnc` is running
- XFCE processes are still running:
  - `xfce4-session`
  - `xfwm4`
  - `xfdesktop`
  - `xfce4-panel`

## Root cause in plain words

Not usually a missing desktop package or broken VNC install.
More often:

- old `:1` session got stuck,
- session stayed alive,
- desktop stopped repainting,
- restarting the root VNC session creates a clean desktop and fixes it.

## Useful checks

```bash
ps -ef | grep -Ei 'vnc|Xtightvnc|xfce4-session|xfwm4|xfdesktop|xfce4-panel' | grep -v grep
systemctl status vncserver@:1.service --no-pager -l
ls -la /root/.vnc
```

## Root xstartup

Current root VNC startup script:

```bash
#!/bin/bash
xrdb $HOME/.Xresources
startxfce4 &
```

This is fine for the current setup.

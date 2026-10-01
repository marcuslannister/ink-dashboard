#!/bin/sh
# WebLaunch start for Kindle Touch 5.3.7.3 (Mesquite).
# Mesquite renders bin/dash.html. Do not redirect to the bridge. A failed
# refresh replaces that document with a blank page that does not refresh again.
# This file stays loaded, reloads itself every minute, and retries the bridge
# in an iframe. The bridge serves the Kindle scaling at /?k=1.
# Wi-Fi only. Do not use USBNetwork (192.168.15.201).
LOG=/mnt/us/extensions/WebLaunch/run.log
APP=/mnt/us/extensions/WebLaunch
BRIDGE_URL=http://192.168.8.4:8787/?k=1
exec > "$LOG" 2>&1
echo "=== start ==="
sqlite3 /var/local/appreg.db "update properties set value='/usr/bin/mesquite -l com.PaulFreund.WebLaunch -c $APP/bin/' where handlerId='com.PaulFreund.WebLaunch' and name='command';"
echo "using wifi"
printf '<!DOCTYPE html>\n<html><head><meta http-equiv="Content-Type" content="text/html; charset=utf-8"><meta http-equiv="refresh" content="60"><title>Ink Dashboard</title><style>html,body{margin:0;padding:0;overflow:hidden;background:#fff}iframe{border:0;width:600px;height:800px}</style></head><body><iframe src="%s"></iframe></body></html>\n' "$BRIDGE_URL" > "$APP/bin/dash.html"
lipc-set-prop com.lab126.appmgrd stop "app://com.PaulFreund.WebLaunch"
sleep 1
lipc-set-prop com.lab126.winmgr orientationLock U
lipc-set-prop com.lab126.powerd preventScreenSaver 1
echo "start"
lipc-set-prop com.lab126.appmgrd start "app://com.PaulFreund.WebLaunch"
echo "EXIT: $?"

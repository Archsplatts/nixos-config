#!/bin/sh

set +e

dbus-update-activation-environment --systemd XDG_SESSION_ID DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP

swaybg -i ~/Images/Wallpapers/snowflakes.jpg >/dev/null 2>&1 &

mako >/dev/null 2>&1 &

gammastep >/dev/null 2>&1 &

wl-clip-persist --clipboard regular --reconnect-tries 0 &
wl-paste --type text --watch cliphist store -max-items 100 &

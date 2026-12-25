#!/usr/bin/env bash

options="this option doesn't work yet\nSuspend\nLogout\nReboot\nShutdown"

selected=$(printf '%b' "$options" | dmenu -l 5 -i -p "Power:" \
    -fn "Poppins:size=12" \
    -nb "#222222" \
    -nf "#FFFFFF" \
    -sb "#285577" \
    -sf "#ffffff")

case "$selected" in
    Lock)
        ~/.config/i3/lock.sh
        ;;
    Suspend)
        systemctl suspend
        ;;
    Logout)
        i3-msg exit
        ;;
    Reboot)
        systemctl reboot
        ;;
    Shutdown)
        systemctl poweroff
        ;;
esac

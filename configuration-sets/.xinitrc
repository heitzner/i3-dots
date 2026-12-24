#!/bin/sh

# Ensure system xinitrc scripts (like D-Bus) are sourced
if [ -d /etc/X11/xinit/xinitrc.d ] ; then
    for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
        [ -x "$f" ] && . "$f"
    done
    unset f
fi

[ -f ~/.Xresources ] && xrdb -merge ~/.Xresources

# Start i3 inside a clean D-Bus session
exec dbus-run-session i3

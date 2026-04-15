#!/bin/bash

rm -f /tmp/.X*-lock /tmp/.X11-unix/X*

Xvfb :1 -screen 0 1600x900x24 -nolisten tcp &

export DISPLAY=:1

openbox &
sleep 1

x11vnc -display :1 -nopw -listen localhost -forever -shared &
sleep 1

websockify --web /usr/share/novnc/ 6080 localhost:5900
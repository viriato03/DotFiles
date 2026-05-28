#!/bin/bash

# If Waybar passes the "menu" argument (Left Click)
if [ "$1" == "menu" ]; then
    cliphist list | rofi -dmenu -p "Clipboard" | cliphist decode | wl-copy

# If Waybar passes the "wipe" argument (Middle Click)
elif [ "$1" == "wipe" ]; then
    cliphist wipe
    notify-send "Clipboard" "History completely wiped!"
fi
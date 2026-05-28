#!/bin/bash

# Read the Hyprland config, find lines with keybindings, and show them in rofi
grep -E "(^bind =|^bindm =)" ~/.config/hypr/hyprland.conf | \
sed 's/bind = //g; s/bindm = //g' | \
rofi -dmenu -i -p "Keybindings"

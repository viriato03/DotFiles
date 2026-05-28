#!/bin/bash

# Run Pywal on the image that Waypaper just clicked
wal -q -i "$1"

# Restart Waybar to apply the new colors
~/.config/waybar/scripts/launch.sh

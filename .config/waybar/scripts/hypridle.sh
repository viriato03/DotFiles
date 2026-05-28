#!/bin/bash

# If Waybar asks for the status to display the icon
if [ "$1" == "status" ]; then
    if pgrep -x "hypridle" > /dev/null; then
        # Hypridle is running (Normal mode, screens will sleep)
        echo '{"text": "", "tooltip": "Caffeine: Inactive", "class": "deactivated"}'
    else
        # Hypridle is NOT running (Caffeine mode, screens stay awake)
        echo '{"text": "", "tooltip": "Caffeine: Active", "class": "activated"}'
    fi
    
# If you click the button on Waybar
elif [ "$1" == "toggle" ]; then
    if pgrep -x "hypridle" > /dev/null; then
        killall hypridle
    else
        hypridle &
    fi
fi
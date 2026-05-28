#!/bin/bash

# 1. Count official Arch updates
official=$(checkupdates 2>/dev/null | wc -l)

# 2. Count AUR updates
aur=$(yay -Qu --aur 2>/dev/null | wc -l)

# 3. Add them together
total=$((official + aur))

# 4. Determine the color class
if [ "$total" -eq 0 ]; then
    css_class=""
elif [ "$total" -lt 15 ]; then
    css_class="green"
elif [ "$total" -lt 50 ]; then
    css_class="yellow"
else
    css_class="red"
fi

# 5. Send to Waybar 
printf '{"text": "%s", "class": "%s", "tooltip": "Official: %s\\nAUR: %s"}\n' "$total" "$css_class" "$official" "$aur"
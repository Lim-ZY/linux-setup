#!/usr/bin/env bash

# Adjust brightness based on the argument passed
if [[ "$1" == "up" ]]; then
    brightnessctl -e4 -n2 -q set 5%+
elif [[ "$1" == "down" ]]; then
    brightnessctl -e4 -n2 -q set 5%-
else
    echo "Usage: $0 {up|down}"
    exit 1
fi

# Retrieve the new brightness percentage
brightness=$(brightnessctl -m | awk -F, '{print $4}' | tr -d '%')

# Send the notification
# -a: App name
# -u: Urgency (low means it won't interrupt fullscreen apps)
# -r: Replace ID (using a static ID like 9991 ensures the notification overwrites itself instead of spamming your screen)
# -t: Timeout in milliseconds
# -h int:value: The magic flag that creates the progress bar
dunstify -a "   ${brightness}%" -u low -r 9991 -h int:value:"$brightness" -i "display-brightness-symbolic" "" -t 2000

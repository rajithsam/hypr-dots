#!/bin/bash
# Minimalist weather script for Waybar
weather=$(curl -s "wttr.in/?format=%c+%t")
condition=$(echo $weather | awk '{print $1}')
temp=$(echo $weather | awk '{print $2}')

# Map emojis to Nerd Font icons
case $condition in
    "☀️") icon="󰖙" ;; # Sunny
    "☁️") icon="󰖐" ;; # Cloudy
    "🌧️") icon="󰖗" ;; # Rain
    "❄️") icon="󰼶" ;; # Snow
    *) icon="󰖐" ;;    # Default
esac

echo "$icon $temp"
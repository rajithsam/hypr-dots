#!/bin/bash

# Directory where themes are stored
THEME_DIR="$HOME/.config/theme/themes"
SCRIPTS_DIR="$HOME/.config/theme/scripts"

# List themes and show in Rofi
selected_theme=$(ls "$THEME_DIR" | rofi -dmenu -p "󱥚 Select Theme" -i)

# If a theme was selected, apply it
if [ -n "$selected_theme" ]; then
    "$SCRIPTS_DIR/switch_theme.sh" "$selected_theme"
    dunstify -a "Theme Manager" "Theme Switched" "Applied theme: $selected_theme" -i "preferences-desktop-theme" -u normal
fi

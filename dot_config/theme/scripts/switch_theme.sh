#!/bin/bash

THEME=$1
THEME_DIR="$HOME/.config/theme/themes/$THEME"

if [ ! -d "$THEME_DIR" ]; then
    echo "Theme $THEME not found in $HOME/.config/theme/themes/"
    exit 1
fi

# 1. Update symlinks for apps that support imports
ln -sf "$THEME_DIR/colors.css" "$HOME/.config/theme/colors.css"
ln -sf "$THEME_DIR/colors.conf" "$HOME/.config/theme/colors.conf"
ln -sf "$THEME_DIR/colors-kitty.conf" "$HOME/.config/theme/colors-kitty.conf"
ln -sf "$THEME_DIR/colors.rasi" "$HOME/.config/theme/colors.rasi"
ln -sf "$THEME_DIR/colors.sh" "$HOME/.config/theme/colors.sh"

# 2. Special handling for Dunst (no import support)
source "$THEME_DIR/colors.sh"
envsubst '$bg $fg $blue $red' < "$HOME/.config/theme/dunstrc.template" > "$HOME/.config/dunst/dunstrc"

# 3. Reload applications
# Hyprland
hyprctl reload

# Waybar
killall waybar && waybar &

# Dunst
killall dunst && dunst &

# Kitty — send colors to every running kitty instance via its socket
for socket in /tmp/kitty-theme-socket-*; do
    [ -S "$socket" ] && \
        kitty @ --to "unix:$socket" set-colors --all \
            "$THEME_DIR/colors-kitty.conf" 2>/dev/null || true
done

# 4. GTK/Nautilus Theming
"$HOME/.config/theme/scripts/generate_gtk_theme.sh" "$THEME_DIR"

# 5. KDE/Qt Theming and Alignment
"$HOME/.config/theme/scripts/setup_qt_theme.sh" "$THEME_DIR"

# 6. Antigravity Theming
"$HOME/.config/theme/scripts/update_antigravity.sh" "$THEME_DIR"

echo "Theme $THEME applied!"


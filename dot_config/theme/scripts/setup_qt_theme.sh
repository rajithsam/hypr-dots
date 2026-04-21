#!/bin/bash
# setup_qt_theme.sh - Aligns KDE/Qt themes and fonts with the system theme
# Called by switch_theme.sh

THEME_DIR="$1"
if [ -z "$THEME_DIR" ]; then
    echo "Usage: $0 <theme_directory>"
    exit 1
fi

source "$THEME_DIR/colors.sh"

# Convert hex colors to KDE format (R,G,B)
hex_to_rgb() {
    local hex=${1#\#}
    printf "%d,%d,%d" 0x${hex:0:2} 0x${hex:2:2} 0x${hex:4:2}
}

RGB_BG=$(hex_to_rgb "$bg")
RGB_BG_S=$(hex_to_rgb "$bg_s")
RGB_FG=$(hex_to_rgb "$fg")
RGB_BLUE=$(hex_to_rgb "$blue")
RGB_GRAY=$(hex_to_rgb "$gray")

# 1. Update kdeglobals using kwriteconfig6
# General colors
kwriteconfig6 --file kdeglobals --group General --key BackgroundNormal "$RGB_BG"
kwriteconfig6 --file kdeglobals --group General --key ForegroundNormal "$RGB_FG"
kwriteconfig6 --file kdeglobals --group General --key BackgroundAlternate "$RGB_BG_S"

# Colors:Window
kwriteconfig6 --file kdeglobals --group "Colors:Window" --key BackgroundNormal "$RGB_BG"
kwriteconfig6 --file kdeglobals --group "Colors:Window" --key ForegroundNormal "$RGB_FG"

# Colors:Button
kwriteconfig6 --file kdeglobals --group "Colors:Button" --key BackgroundNormal "$RGB_BG_S"
kwriteconfig6 --file kdeglobals --group "Colors:Button" --key ForegroundNormal "$RGB_FG"

# Colors:Selection
kwriteconfig6 --file kdeglobals --group "Colors:Selection" --key BackgroundNormal "$RGB_BLUE"
kwriteconfig6 --file kdeglobals --group "Colors:Selection" --key ForegroundNormal "$RGB_BG"

# Fonts - Align with Kitty (size 10)
# KDE uses a different font format in kdeglobals, but qt*ct is more common for font override
FONT_GENERAL="Noto Sans,10,-1,5,50,0,0,0,0,0"
FONT_FIXED="JetBrainsMono Nerd Font,10,-1,5,50,0,0,0,0,0"

kwriteconfig6 --file kdeglobals --group General --key font "$FONT_GENERAL"
kwriteconfig6 --file kdeglobals --group General --key fixed "$FONT_FIXED"

# 2. Update qt5ct and qt6ct
# We update the .conf files directly to ensure font size 10 and consistent style
for CT_CONF in "$HOME/.config/qt5ct/qt5ct.conf" "$HOME/.config/qt6ct/qt6ct.conf"; do
    if [ -f "$CT_CONF" ]; then
        # Update fonts
        sed -i "s/^general=.*/general=\"$FONT_GENERAL\"/" "$CT_CONF"
        sed -i "s/^fixed=.*/fixed=\"$FONT_FIXED\"/" "$CT_CONF"
        
        # Update style to Breeze (works best with kdeglobals)
        sed -i "s/^style=.*/style=Breeze/" "$CT_CONF"
        
        # Ensure custom palette is used so it respects our colors
        sed -i "s/^custom_palette=.*/custom_palette=true/" "$CT_CONF"
    fi
done

# 3. Kvantum (if used)
# Kvantum usually needs its own theme, but we can at least point it to a dark one
if [ -d "$HOME/.config/Kvantum" ]; then
    # We could do more here, but Breeze is safer for alignment
    echo "Kvantum detected, ensure it's set to match Breeze if preferred."
fi

echo "KDE/Qt theme alignment complete!"

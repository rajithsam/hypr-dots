#!/bin/bash

THEME_DIR=$1
SETTINGS_FILE="$HOME/.config/Antigravity/User/settings.json"

if [ ! -f "$THEME_DIR/colors.sh" ]; then
    echo "colors.sh not found in $THEME_DIR"
    exit 1
fi

# Source the colors
source "$THEME_DIR/colors.sh"

# Update settings.json using jq
# Note: we use hex colors from colors.sh
jq --arg bg "$bg" \
   --arg bgs "$bg_s" \
   --arg fg "$fg" \
   --arg blue "$blue" \
   --arg purple "$purple" \
   --arg aqua "$aqua" \
   --arg red "$red" \
   --arg orange "$orange" \
   --arg yellow "$yellow" \
   --arg green "$green" \
   --arg gray "$gray" \
   '.["workbench.colorCustomizations"] = {
    "editor.background": $bg,
    "editor.foreground": $fg,
    "sideBar.background": $bg,
    "sideBar.foreground": $fg,
    "activityBar.background": $bgs,
    "activityBar.foreground": $fg,
    "activityBar.activeBorder": $blue,
    "statusBar.background": $bgs,
    "statusBar.foreground": $fg,
    "titleBar.activeBackground": $bgs,
    "titleBar.activeForeground": $fg,
    "terminal.background": $bg,
    "terminal.foreground": $fg,
    "terminal.ansiBlack": $bg,
    "terminal.ansiRed": $red,
    "terminal.ansiGreen": $green,
    "terminal.ansiYellow": $yellow,
    "terminal.ansiBlue": $blue,
    "terminal.ansiMagenta": $purple,
    "terminal.ansiCyan": $aqua,
    "terminal.ansiWhite": $fg,
    "editorCursor.foreground": $blue,
    "editor.lineHighlightBackground": ($bgs + "33"),
    "list.activeSelectionBackground": ($blue + "33"),
    "list.hoverBackground": ($bg + "11")
   }' "$SETTINGS_FILE" > "$SETTINGS_FILE.tmp" && mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"

echo "Antigravity theme updated to match $THEME_DIR"

#!/bin/bash

# This script bridges GNOME GSettings wallpaper changes to awww-daemon.
# It allows GNOME applications like Loupe (Image Viewer) to set the wallpaper.

update_wallpaper() {
    # Get current color scheme
    SCHEME=$(gsettings get org.gnome.desktop.interface color-scheme)
    
    if [[ "$SCHEME" == *'dark'* ]]; then
        URI=$(gsettings get org.gnome.desktop.background picture-uri-dark)
    else
        URI=$(gsettings get org.gnome.desktop.background picture-uri)
    fi

    # Remove 'file://' and quotes.
    # URI format is usually: 'file:///home/user/path%20to/image.jpg'
    IMAGE_PATH=$(echo "$URI" | sed -e "s/^'//" -e "s/'$//" -e "s/^file:\/\///")
    
    # URL Decode (handle spaces %20, etc.)
    IMAGE_PATH=$(printf '%b' "${IMAGE_PATH//%/\\x}")

    if [[ -f "$IMAGE_PATH" ]]; then
        echo "Setting wallpaper to: $IMAGE_PATH"
        awww img "$IMAGE_PATH" --transition-type grow --transition-fps 60 --transition-duration 1
    else
        # If the file doesn't exist (like the default adwaita ones), don't do anything
        echo "Image not found: $IMAGE_PATH"
    fi
}

# Initial update
update_wallpaper

# Monitor GSettings for changes
# We monitor the background schema and the interface schema (for dark mode toggle)
# Using gsettings monitor is simpler than dbus-monitor for this purpose.
(
    gsettings monitor org.gnome.desktop.background &
    gsettings monitor org.gnome.desktop.interface color-scheme &
) | while read -r line; do
    # When any change is detected, trigger update
    # We debounce slightly to avoid multiple calls if both uri and uri-dark change
    sleep 0.1
    update_wallpaper
done

#!/bin/bash

# Monitor for common file transfer processes
# gvfsd-copy/move are used by Nautilus
TRANSFERS=$(pgrep -x "gvfsd-copy|gvfsd-move|rsync|cp|mv")

if [ -n "$TRANSFERS" ]; then
    # We found active transfers!
    # Output JSON for Waybar
    echo "{\"text\": \"󰆒 Copying...\", \"tooltip\": \"Active file transfer detected\", \"class\": \"transferring\"}"
else
    # No transfers active
    echo "{\"text\": \"\", \"class\": \"idle\"}"
fi

#!/bin/bash
set -e

echo "=== Step 1: Install Nautilus & all extensions ==="
sudo pacman -S --noconfirm \
  nautilus \
  file-roller \
  loupe \
  sushi \
  nautilus-image-converter \
  nautilus-share \
  gedit \
  evince \
  totem \
  baobab \
  gvfs \
  gvfs-mtp \
  gvfs-smb \
  gvfs-gphoto2 \
  gvfs-afc

echo "=== Step 2: Remove Dolphin & related KDE file manager packages ==="
sudo pacman -Rns --noconfirm dolphin dolphin-plugins 2>/dev/null || true

echo "=== Step 3: Set Nautilus as default file manager (xdg-mime) ==="
xdg-mime default org.gnome.Nautilus.desktop inode/directory
xdg-mime default org.gnome.Nautilus.desktop x-directory/normal

echo "=== Step 4: Set default apps by MIME type ==="
# Images
xdg-mime default org.gnome.Loupe.desktop image/jpeg
xdg-mime default org.gnome.Loupe.desktop image/png
xdg-mime default org.gnome.Loupe.desktop image/gif
xdg-mime default org.gnome.Loupe.desktop image/webp
xdg-mime default org.gnome.Loupe.desktop image/svg+xml
xdg-mime default org.gnome.Loupe.desktop image/bmp
xdg-mime default org.gnome.Loupe.desktop image/tiff

# Archives (zip, tar, etc.)
xdg-mime default org.gnome.FileRoller.desktop application/zip
xdg-mime default org.gnome.FileRoller.desktop application/x-tar
xdg-mime default org.gnome.FileRoller.desktop application/x-bzip2
xdg-mime default org.gnome.FileRoller.desktop application/x-gzip
xdg-mime default org.gnome.FileRoller.desktop application/x-xz
xdg-mime default org.gnome.FileRoller.desktop application/x-7z-compressed
xdg-mime default org.gnome.FileRoller.desktop application/x-rar
xdg-mime default org.gnome.FileRoller.desktop application/gzip

# Text files
xdg-mime default org.gnome.gedit.desktop text/plain
xdg-mime default org.gnome.gedit.desktop text/x-shellscript
xdg-mime default org.gnome.gedit.desktop application/json
xdg-mime default org.gnome.gedit.desktop application/xml
xdg-mime default org.gnome.gedit.desktop text/xml
xdg-mime default org.gnome.gedit.desktop text/css
xdg-mime default org.gnome.gedit.desktop text/javascript
xdg-mime default org.gnome.gedit.desktop text/markdown
xdg-mime default org.gnome.gedit.desktop text/x-python
xdg-mime default org.gnome.gedit.desktop text/x-csrc

# PDFs
xdg-mime default org.gnome.Evince.desktop application/pdf

# Videos
xdg-mime default org.gnome.Totem.desktop video/mp4
xdg-mime default org.gnome.Totem.desktop video/x-matroska
xdg-mime default org.gnome.Totem.desktop video/webm
xdg-mime default org.gnome.Totem.desktop video/avi

echo "=== Step 5: Update mimeapps.list ==="
mkdir -p ~/.config
cat > ~/.config/mimeapps.list << 'EOF'
[Default Applications]
inode/directory=org.gnome.Nautilus.desktop
x-directory/normal=org.gnome.Nautilus.desktop

image/jpeg=org.gnome.Loupe.desktop
image/png=org.gnome.Loupe.desktop
image/gif=org.gnome.Loupe.desktop
image/webp=org.gnome.Loupe.desktop
image/svg+xml=org.gnome.Loupe.desktop
image/bmp=org.gnome.Loupe.desktop
image/tiff=org.gnome.Loupe.desktop

application/zip=org.gnome.FileRoller.desktop
application/x-tar=org.gnome.FileRoller.desktop
application/x-bzip2=org.gnome.FileRoller.desktop
application/x-gzip=org.gnome.FileRoller.desktop
application/gzip=org.gnome.FileRoller.desktop
application/x-xz=org.gnome.FileRoller.desktop
application/x-7z-compressed=org.gnome.FileRoller.desktop
application/x-rar=org.gnome.FileRoller.desktop

text/plain=org.gnome.gedit.desktop
text/x-shellscript=org.gnome.gedit.desktop
application/json=org.gnome.gedit.desktop
application/xml=org.gnome.gedit.desktop
text/xml=org.gnome.gedit.desktop
text/css=org.gnome.gedit.desktop
text/javascript=org.gnome.gedit.desktop
text/markdown=org.gnome.gedit.desktop
text/x-python=org.gnome.gedit.desktop
text/x-csrc=org.gnome.gedit.desktop

application/pdf=org.gnome.Evince.desktop

video/mp4=org.gnome.Totem.desktop
video/x-matroska=org.gnome.Totem.desktop
video/webm=org.gnome.Totem.desktop
video/avi=org.gnome.Totem.desktop
EOF

echo "=== Step 6: Set Nautilus as XDG portal file chooser ==="
mkdir -p ~/.config
cat > ~/.config/xdg-desktop-portal-hyprland/hyprland-portals.conf 2>/dev/null || true

# Make sure GTK portal handles file chooser for browsers
mkdir -p /etc/xdg
sudo tee /etc/xdg/xdg-desktop-portal.conf > /dev/null << 'PORTALEOF'
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.FileChooser=gtk
PORTALEOF

echo "=== Step 7: Update xdg-user-dirs ==="
xdg-user-dirs-update

echo ""
echo "All done! Please log out and log back in for full effect."
echo "Then launch Nautilus with: nautilus"

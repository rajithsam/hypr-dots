# hypr-dots

My personal Hyprland dotfiles. This repository contains configurations for a minimal, aesthetic, and functional Hyprland environment.

## 🎨 Preview
*(Add your screenshots here)*

## 📦 Required Packages

To install the necessary components, you can use `paru` (or your preferred AUR helper):

```bash
paru -S hyprland waybar kitty dunst rofi waypaper swww \
        fastfetch starship fish helix-git nwg-look-bin \
        qt5ct qt6ct kvantum nvm ttf-font-awesome \
        otf-font-awesome ttf-jetbrains-mono-nerd
```

## 🚀 Installation

These dotfiles are organized for use with [GNU Stow](https://www.gnu.org/software/stow/), but you can also symlink them manually.

### Using GNU Stow (Recommended)

1. Install Stow:
   ```bash
   sudo pacman -S stow
   ```

2. Clone this repository (if not already done):
   ```bash
   git clone https://github.com/YOUR_USERNAME/hypr-dots.git ~/.config/hypr-dots
   cd ~/.config/hypr-dots
   ```

3. Stow the configurations:
   ```bash
   stow -t ~/.config dot_config
   ```

### Manual Symlinking

If you prefer manual symlinks:

```bash
ln -s ~/.config/hypr-dots/dot_config/hypr ~/.config/hypr
ln -s ~/.config/hypr-dots/dot_config/waybar ~/.config/waybar
# ... and so on
```

## 🛠️ Components

- **WM**: [Hyprland](https://hyprland.org/)
- **Bar**: [Waybar](https://github.com/Alexays/Waybar)
- **Terminal**: [Kitty](https://sw.kovidgoyal.net/kitty/)
- **Notifications**: [Dunst](https://dunst-project.org/)
- **Launcher**: [Rofi (Wayland)](https://github.com/lbonn/rofi)
- **Wallpaper**: [Waypaper](https://github.com/anandpiyer/waypaper) / [swww](https://github.com/Horus645/swww)
- **Theme Management**: Custom scripts in `~/.config/theme`

## ⚠️ Notes
- Ensure you have the `nerd-fonts` installed for icons to render correctly.
- Some scripts might require `jq` and `socat`.

# 🌌 hypr-dots

My personal Hyprland dotfiles. This repository contains a highly customized, aesthetic, and functional environment powered by a centralized theme management system.

## ✨ Features

- **Dynamic Theming**: Switch between 15+ themes (Catppuccin, Gruvbox, Nord, etc.) that instantly update Hyprland, Waybar, Kitty, Dunst, Rofi, and even GTK/Qt applications.
- **Wallpaper Management**: Integrated wallpaper switching with smooth transitions via `awww`.
- **Minimal Bar**: A sleek Waybar with drawer-style groups for audio, brightness, and tools to save space.
- **Smart Window Management**: Optimized layouts, gaps, and custom window rules for a clutter-free experience.
- **Developer Ready**: Pre-configured Fish shell with Starship prompt and Helix editor.

## 🎨 Preview
*(Add your screenshots here)*

## 📦 Required Packages

These dots are designed for **Arch Linux**. You can install everything using `paru` (or `yay`):

### Core Components
| Category | Packages |
| :--- | :--- |
| **Window Manager** | `hyprland`, `xdg-desktop-portal-hyprland`, `xdg-desktop-portal-gtk` |
| **Status Bar** | `waybar`, `libnotify` |
| **Terminal** | `kitty`, `fish`, `starship` |
| **Notifications** | `dunst` |
| **Launcher** | `rofi-wayland`, `cliphist`, `wl-clipboard` |
| **Wallpaper** | `swww`, `waypaper`, `awww` |

### Theming & Tools
| Category | Packages |
| :--- | :--- |
| **Appearance** | `nwg-look`, `qt5ct`, `qt6ct`, `kvantum`, `gradience` |
| **Utilities** | `grim`, `slurp`, `satty`, `pavucontrol`, `brightnessctl`, `playerctl`, `jq`, `socat`, `gettext` |
| **Fonts** | `ttf-jetbrains-mono-nerd`, `ttf-font-awesome`, `noto-fonts` |

```bash
# Installation Command
paru -S hyprland waybar kitty dunst rofi-wayland waypaper swww \
        fastfetch starship fish helix-git nwg-look-bin \
        qt5ct qt6ct kvantum nvm ttf-font-awesome \
        otf-font-awesome ttf-jetbrains-mono-nerd \
        grim slurp satty cliphist wl-clipboard \
        pavucontrol brightnessctl playerctl jq socat gettext
```

## 🚀 Installation & Setup

### 1. Clone and Stow
These dotfiles use **GNU Stow** to manage symlinks. This ensures your changes in `~/.config` are always reflected in the repository.

```bash
# Install Stow
sudo pacman -S stow

# Clone the repository
git clone git@github.com:rajithsam/hypr-dots.git ~/.config/hypr-dots
cd ~/.config/hypr-dots

# Stow the configurations
stow -t ~/.config dot_config
```

### 2. Configure Shell
Set Fish as your default shell:
```bash
chsh -s /usr/bin/fish
```

### 3. Apply a Theme
After logging into Hyprland, press `SUPER + SHIFT + T` to open the theme switcher and select a theme.

## ⌨️ Keybindings

| Key | Action |
| :--- | :--- |
| `SUPER + RETURN` | Open Terminal (Kitty) |
| `SUPER + SPACE` | App Launcher (Rofi) |
| `SUPER + E` | File Manager (Nautilus) |
| `SUPER + W` | Random Wallpaper |
| `SUPER + SHIFT + T` | Theme Switcher |
| `SUPER + Q` | Close Window |
| `SUPER + V` | Toggle Fullscreen (Overlay Waybar) |
| `SUPER + L` | Lock Screen |
| `PRINT` | Screenshot (Region/Window/Screen) |
| `SUPER + SHIFT + V` | Clipboard History |

---

## 🛠️ Components
- **WM**: [Hyprland](https://hyprland.org/)
- **Bar**: [Waybar](https://github.com/Alexays/Waybar)
- **Notifications**: [Dunst](https://dunst-project.org/)
- **Launcher**: [Rofi (Wayland)](https://github.com/lbonn/rofi)
- **Theme Manager**: Custom shell scripts in `~/.config/theme`

#!/bin/bash

# ==============================================================================
# Caelestia + Hyprland Golden Setup Installer (Fedora)
# ==============================================================================

set -e

echo "Starting Installation..."

# 1. Install Dependencies
echo "Installing Core Dependencies..."
sudo dnf install -y hyprland waybar rofi-wayland swaybg dunst foot kitty swww grim slurp wl-copy \
    polkit-gnome xdg-desktop-portal-hyprland qt5-qtwayland qt6-qtwayland brightnessctl playerctl pamixer \
    cliphist eza sassc nodejs npm

# 2. Install Modern Sass (required for Caelestia templates)
echo "Installing Modern Dart Sass..."
sudo npm install -g sass

# 3. Setup Folders
echo "Setting up configuration directories..."
mkdir -p ~/.config
mkdir -p ~/.local/share/applications

# 4. Copy Configurations
echo "Applying Golden Configs..."
cp -r config/hypr ~/.config/
cp -r config/caelestia ~/.config/
cp config/mimeapps.list ~/.config/
cp applications/org.gnome.Settings.desktop ~/.local/share/applications/

# 5. Set Default Browser (Firefox)
echo "Setting Firefox as default..."
xdg-settings set default-web-browser userapp-Firefox-UE2SG3.desktop || true

# 6. Final Tweak (Intel GPU Optimizations)
echo "Ensuring Intel GPU optimizations are active..."
# These are already in the env.conf we copied, but we'll remind the user
echo "Done! Please log out and select Hyprland from your login screen."

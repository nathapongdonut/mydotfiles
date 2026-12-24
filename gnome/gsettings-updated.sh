#!/usr/bin/env bash
# GNOME v2 ricing update — Cute Pink/Skyblue + extensions-ready
# Idempotent: gsettings overwrite; safe to rerun.
set -euo pipefail

have() { command -v "$1" >/dev/null 2>&1; }
have gsettings || { echo "gsettings not found"; exit 0; }

# Appearance: dark base (better for pastel pink/blue contrast)
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' || true

# Cute theme / icons / fonts
gsettings set org.gnome.desktop.interface gtk-theme 'Catppuccin-Latte' || true
gsettings set org.gnome.desktop.interface icon-theme 'Papirus' || true
gsettings set org.gnome.desktop.interface font-name 'Noto Sans 10' || true
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font 10' || true
gsettings set org.gnome.desktop.interface cursor-theme 'Adwaita' || true

# Favorites (Files, Ghostty, Firefox) — keep from v1
gsettings set org.gnome.shell favorite-apps \
  "['org.gnome.Nautilus.desktop', 'com.mitchellh.ghostty.desktop', 'org.mozilla.firefox.desktop']" || true

# Nautilus prefs
gsettings set org.gnome.nautilus.preferences show-hidden-files true || true

# Window management: center new windows
gsettings set org.gnome.shell.extensions.user-theme name 'Catppuccin-Latte' || true

echo "GNOME v2 ricing keys applied (pink/skyblue theme + fonts)."

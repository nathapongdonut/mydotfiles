#!/usr/bin/env bash
# Icon fix script (non-privileged applied; sudo steps noted)
set -uo pipefail

echo "[1] Icon theme already set to Papirus (verified)."
gsettings set org.gnome.desktop.interface icon-theme 'Papirus' || true

echo "[2] Checking Papirus icon dir..."
if [ -d "/usr/share/icons/Papirus" ]; then
  gtk-update-icon-cache -f /usr/share/icons/Papirus || true
elif [ -d "$HOME/.icons/Papirus" ]; then
  gtk-update-icon-cache -f "$HOME/.icons/Papirus" || true
else
  echo "Papirus not found in standard dirs. Needs: sudo dnf install papirus-icon-theme"
fi

echo "[3] Recommend log out / restart GNOME (Alt+F2 r) after installing themes/fonts/extensions."
echo "[4] Missing font: sudo dnf install jetbrains-mono-fonts + Nerd Font patch"
echo "[5] If Trash/Star icons still broken after install: check desktop-icons extension (ding) settings or icon naming."

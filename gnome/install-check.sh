#!/usr/bin/env bash
# Install-check script for GNOME ricing (Fedora 44 / GNOME 50.5)
# Interactive: prompts for missing items and recommends install commands.
set -uo pipefail

MISSING=()

check() {
  local name="$1" check_cmd="$2"
  if eval "$check_cmd"; then
    echo "[✓] $name"
  else
    echo "[✗] $name MISSING"
    MISSING+=("$name")
  fi
}

# 1. Theme (Catppuccin-Latte)
check "Theme Catppuccin-Latte" 'ls ~/.themes/ 2>/dev/null | grep -qi "catppuccin"'

# 2. Icon theme (Papirus)
check "Icon Papirus" 'ls ~/.icons/ 2>/dev/null | grep -qi "papirus" || dnf list installed papirus-icon-theme 2>/dev/null | grep -q papirus || ls /usr/share/icons/papirus 2>/dev/null'

# 3. Font (JetBrainsMono Nerd Font)
check "Font JetBrainsMono" 'fc-list 2>/dev/null | grep -i "JetBrainsMono" >/dev/null'

# 4. GNOME extension User Themes
check "Extension user-theme" 'ls /usr/lib/gnome-shell/extensions/user-theme /usr/share/gnome-shell/extensions/user-theme 2>/dev/null || ls /usr/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null'

# 5. gsettings binary
check "Binary gsettings" 'command -v gsettings >/dev/null 2>&1'

echo ""
if [ ${#MISSING[@]} -eq 0 ]; then
  echo "All items present. You can run gsettings-updated.sh now."
  exit 0
fi

echo "Missing: ${MISSING[*]}"
for item in "${MISSING[@]}"; do
  read -rp "Install $item? [y/N] " ans
  case "$ans" in
    [yY]* )
      case "$item" in
        "Theme Catppuccin-Latte")
          echo "Recommended: git clone https://github.com/catppuccin/gtk.git ~/.themes/catppuccin-gtk && ln -sf ~/.themes/catppuccin-gtk/Catppuccin-Latte ~/.themes/Catppuccin-Latte"
          ;;
        "Icon Papirus")
          echo "Recommended: sudo dnf install papirus-icon-theme"
          ;;
        "Font JetBrainsMono Nerd")
          echo "Recommended: sudo dnf install jetbrains-mono-fonts; then patch Nerd Font or download from https://github.com/ryanoasis/nerd-fonts"
          ;;
        "Extension user-theme")
          echo "Recommended: sudo dnf install gnome-shell-extension-user-theme; then restart GNOME (Alt+F2 r or log out)"
          ;;
      esac
      ;;
    * ) echo "Skipped $item."
  esac
done

echo ""
echo "When done, run: bash $PWD/gsettings-updated.sh"

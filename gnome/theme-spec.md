# GNOME Theme Spec — Cute Pink + Skyblue
# Source: custom / downloadable (GitHub themes, e.g., Catppuccin Latte, Orchis Pink)
# Deploy: copy theme to ~/.themes/; icon theme to ~/.icons/; fonts to ~/.local/share/fonts/

COLOR_PRIMARY_PINK="#FFC0CB"    # Cotton Pink
COLOR_PRIMARY_SKY="#87CEEB"    # Sky Blue
COLOR_ACCENT="#FFB6C1"        # Light Pink

THEME_NAME="Catppuccin-Latte"   # or "Orchis-Pink" — ensures pink/blue pastel palette
ICON_THEME="Papirus"           # or "Tela-circle" — cute, rounded
FONT_UI="Noto Sans"            # clean sans for UI
FONT_MONO="JetBrainsMono Nerd Font"  # cute mono nerd font

# gsettings keys to apply (see gsettings-updated.sh)
# org.gnome.desktop.interface gtk-theme -> THEME_NAME
# org.gnome.desktop.interface icon-theme -> ICON_THEME
# org.gnome.desktop.interface font-name -> FONT_UI 10
# org.gnome.desktop.interface monospace-font-name -> FONT_MONO 10

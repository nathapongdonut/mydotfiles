#!/usr/bin/env bash
# GNOME extensions list for ricing (Fedora 44 / GNOME 50.5)
# Install via dnf / flatpak / https://extensions.gnome.org/ as needed.
# Idempotent: just a reference list; actual install depends on distro package.

EXTS=(
  "blur-my-shell@aunet.dev"
  "dash-to-dock@micxgx.gmail.com"
  "user-theme@gnome-shell-extensions.gcampax.github.com"
  "just-perfection-desktop@just-perfection"
  "caffeine@fcitx"
  "clipboard-indicator@tindux.net"
  "appindicatorsupport@rgcjonas.gmail.com"
  "arc-menu@arc-menu"
  "coverflow-alt-tab@claudiowork"
  "night-light-slider@romainvigier.fr"
)

echo "Recommended GNOME extensions:"
for e in "${EXTS[@]}"; do echo " - $e"; done

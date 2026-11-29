#!/bin/bash
# Installs AeroSlate as one of your own themes and applies it.
#
# `omarchy theme install <repo>` leaves out a cloned theme's hyprland.lua,
# because Lua from a repo is code that would run at login. That file is where
# this theme's blur and rounded corners live, so this script copies the theme
# files into ~/.config/omarchy/themes/aeroslate instead. Read hyprland.lua
# before you run this.
set -euo pipefail

HERE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
DEST="${AEROSLATE_DEST:-$HOME/.config/omarchy/themes/aeroslate}"

mkdir -p "$DEST/backgrounds"
cp "$HERE"/colors.toml "$HERE"/hyprland.lua "$HERE"/shell.*.toml "$DEST/"
[[ -f $HERE/preview.png ]] && cp "$HERE/preview.png" "$DEST/"
cp "$HERE"/backgrounds/* "$DEST/backgrounds/"
rm -rf "$DEST/.git"

echo "Installed to $DEST"

if [[ ${1:-} == "--no-apply" ]]; then
  exit 0
fi

omarchy bar background glassy
omarchy theme set "AeroSlate"

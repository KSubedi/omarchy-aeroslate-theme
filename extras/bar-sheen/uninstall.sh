#!/bin/bash
# Removes the bar sheen patch and its pacman hook. Run with sudo.
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi

DEST=/usr/local/share/omarchy-aeroslate
HOOK=/etc/pacman.d/hooks/95-omarchy-aeroslate-bar.hook

if [[ -f $DEST/bar-aeroslate.py ]]; then
  /usr/bin/python3 "$DEST/bar-aeroslate.py" --revert
fi
rm -f "$HOOK"
rm -rf "$DEST"
echo "Done. Run 'omarchy restart shell' as your user."

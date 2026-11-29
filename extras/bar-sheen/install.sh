#!/bin/bash
# Installs the bar sheen patch and a pacman hook that re-applies it after
# Omarchy updates. Run with sudo.
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo: sudo $0" >&2
  exit 1
fi

HERE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
DEST=/usr/local/share/omarchy-aeroslate
HOOK=/etc/pacman.d/hooks/95-omarchy-aeroslate-bar.hook

install -Dm755 "$HERE/bar-aeroslate.py" "$DEST/bar-aeroslate.py"

mkdir -p "$(dirname "$HOOK")"
cat >"$HOOK" <<HOOK_EOF
# Re-applies the AeroSlate bar sheen whenever Omarchy's Bar.qml is
# installed or upgraded.
[Trigger]
Operation = Install
Operation = Upgrade
Type = Path
Target = usr/share/omarchy/shell/plugins/bar/Bar.qml

[Action]
Description = Applying AeroSlate sheen to the Omarchy bar...
When = PostTransaction
Exec = /usr/bin/python3 $DEST/bar-aeroslate.py
HOOK_EOF

/usr/bin/python3 "$DEST/bar-aeroslate.py"
echo "Done. Run 'omarchy restart shell' as your user to see it."

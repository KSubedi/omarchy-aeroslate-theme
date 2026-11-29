#!/usr/bin/env python3
# Adds the AeroSlate look to the stock Omarchy bar when its background is
# "glassy": a slightly denser tint, a soft sheen, and a bright hairline on the
# bar's inner edge.
#
#   bar-aeroslate.py [--revert] [path/to/Bar.qml]
#
# Idempotent. If Bar.qml has changed upstream so the patch no longer fits, it
# does nothing and says so. install.sh adds a pacman hook that re-applies it
# after each Omarchy update.
import sys

args = [a for a in sys.argv[1:] if a != "--revert"]
REVERT = "--revert" in sys.argv[1:]
PATH = args[0] if args else "/usr/share/omarchy/shell/plugins/bar/Bar.qml"
MARKER = "[aeroslate]"

TINT_OLD = "Math.min(background.a, 0.35))"
TINT_NEW = "Math.max(0.32, Math.min(background.a, 0.44)))"

ANCHOR = """      Rectangle {
        anchors.fill: parent
        color: root.transparent ? "transparent" : (root.glassy ? root.glassBackground : root.background)
      }
"""

SHEEN = f"""
      // {MARKER} AeroSlate sheen
      Rectangle {{
        anchors.fill: parent
        visible: !root.transparent && root.glassy
        gradient: Gradient {{
          orientation: root.vertical ? Gradient.Horizontal : Gradient.Vertical
          GradientStop {{ position: 0.0; color: Qt.rgba(1, 1, 1, 0.09) }}
          GradientStop {{ position: 0.48; color: Qt.rgba(1, 1, 1, 0.015) }}
          GradientStop {{ position: 1.0; color: Qt.rgba(1, 1, 1, 0.035) }}
        }}
      }}

      // {MARKER} bright hairline along the bar's inner screen edge
      Rectangle {{
        visible: !root.transparent && root.glassy
        width: root.vertical ? 1 : parent.width
        height: root.vertical ? parent.height : 1
        x: root.position === "left" ? parent.width - 1 : 0
        y: root.position === "top" ? parent.height - 1 : 0
        gradient: Gradient {{
          orientation: root.vertical ? Gradient.Vertical : Gradient.Horizontal
          GradientStop {{ position: 0.0; color: Qt.rgba(1, 1, 1, 0.28) }}
          GradientStop {{ position: 0.25; color: Qt.rgba(1, 1, 1, 0.14) }}
          GradientStop {{ position: 0.55; color: Qt.rgba(1, 1, 1, 0.22) }}
          GradientStop {{ position: 0.85; color: Qt.rgba(1, 1, 1, 0.14) }}
          GradientStop {{ position: 1.0; color: Qt.rgba(1, 1, 1, 0.26) }}
        }}
      }}
"""

src = open(PATH).read()

if REVERT:
    if SHEEN not in src:
        print("bar-aeroslate: not applied; nothing to revert"); sys.exit(0)
    src = src.replace(SHEEN, "").replace(TINT_NEW, TINT_OLD)
    open(PATH, "w").write(src)
    print("bar-aeroslate: reverted"); sys.exit(0)

if MARKER in src:
    print("bar-aeroslate: already applied"); sys.exit(0)
if src.count(ANCHOR) != 1 or src.count(TINT_OLD) != 1:
    print("bar-aeroslate: Bar.qml is not the version this patch expects; skipping", file=sys.stderr)
    sys.exit(0)

src = src.replace(TINT_OLD, TINT_NEW).replace(ANCHOR, ANCHOR + SHEEN)
open(PATH, "w").write(src)
print("bar-aeroslate: applied")

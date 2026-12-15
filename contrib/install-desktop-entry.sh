#!/bin/sh
# Adds Offerings to Cthulhu to your desktop menu, with its icon.
# Run it from the unpacked release folder:   ./install-desktop-entry.sh
# Touches only your own account (~/.local/share). Undo: ./install-desktop-entry.sh --remove
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
APPS="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
ICONS="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/256x256/apps"
if [ "$1" = "--remove" ]; then
  rm -f "$APPS/offerings-qt.desktop" "$ICONS/offerings.png"
  echo "Removed the menu entry and icon."; exit 0
fi
mkdir -p "$APPS" "$ICONS"
cp "$DIR/offerings.png" "$ICONS/offerings.png"
sed "s|^Exec=.*|Exec=\"$DIR/Offerings-qt\"|" "$DIR/offerings-qt.desktop" > "$APPS/offerings-qt.desktop"
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS" 2>/dev/null || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q "${ICONS%/256x256/apps}" 2>/dev/null || true
echo "Offerings to Cthulhu is in your menu. Copy $APPS/offerings-qt.desktop to ~/Desktop for a desktop icon."

#!/bin/bash
#
# xbar plugin: quick wallpaper switcher
# Lists images from a folder in the macOS menu bar; click one to set it as your desktop picture.
#
# Install:
#   1. Install xbar: https://xbarapp.com
#   2. Edit FOLDER below to point at your own images folder.
#   3. Copy this file into your xbar plugins folder, then `chmod +x wallpaper.5m.sh`.
#   4. Refresh xbar.

FOLDER="$HOME/Pictures/Wallpapers"

if [ -n "$1" ]; then
  osascript -e "tell application \"Finder\" to set desktop picture to POSIX file \"$1\""
  exit 0
fi

echo "🖼"
echo "---"

shopt -s nullglob nocaseglob
found=0
for f in "$FOLDER"/*.jpg "$FOLDER"/*.jpeg "$FOLDER"/*.png "$FOLDER"/*.heic "$FOLDER"/*.tiff "$FOLDER"/*.gif "$FOLDER"/*.bmp; do
  found=1
  name="$(basename "$f")"
  echo "$name | bash='$0' param1=\"$f\" terminal=false"
done

if [ "$found" -eq 0 ]; then
  echo "No images found in $FOLDER"
fi

echo "---"
echo "Refresh | refresh=true"

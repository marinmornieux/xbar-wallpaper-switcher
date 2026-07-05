# xbar Wallpaper Switcher

A tiny [xbar](https://xbarapp.com) plugin that puts your wallpaper images in a macOS menu bar dropdown. Click one, your desktop background changes instantly.

## Why

Most wallpaper apps focus on online collections or auto-rotation. This is for the simpler case: pick from a handful of your own images with one click.

## Install

1. Install [xbar](https://xbarapp.com) (free, open source).
2. Edit `FOLDER` in `wallpaper.5m.sh` to point at your images folder (defaults to `~/Pictures/Wallpapers`).
3. Copy `wallpaper.5m.sh` into your xbar plugins folder.
4. Make it executable:
   ```
   chmod +x wallpaper.5m.sh
   ```
5. Refresh xbar (menu bar icon → Refresh All, or relaunch xbar).

## How it works

xbar runs the script every 5 minutes (the `5m` in the filename) to build the menu. Each image becomes a menu item that re-invokes the same script with the image path as an argument (`bash='$0' param1="..."`), which then runs a one-line AppleScript via `osascript` to set it as the desktop picture.

## License

MIT

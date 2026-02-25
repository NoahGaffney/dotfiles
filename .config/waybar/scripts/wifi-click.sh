#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/.cache"
echo "wifi click: $(date)" >> "$HOME/.cache/waybar.click.log"

# Notify (optional)
command -v notify-send >/dev/null 2>&1 && notify-send "Waybar" "Opening nmtui"

# Terminal fallback chain
if command -v kitty >/dev/null 2>&1; then
  kitty -e nmtui
elif command -v alacritty >/dev/null 2>&1; then
  alacritty -e nmtui
elif command -v wezterm >/dev/null 2>&1; then
  wezterm start -- nmtui
elif command -v foot >/dev/null 2>&1; then
  foot -e nmtui
elif command -v xterm >/dev/null 2>&1; then
  xterm -e nmtui
else
  command -v notify-send >/dev/null 2>&1 && notify-send "Waybar" "No terminal found (install kitty/alacritty/wezterm/foot)"
fi

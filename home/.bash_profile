# ~/.bash_profile
[[ -f ~/.bashrc ]] && . ~/.bashrc

# Auto-start Hyprland on TTY1 (safe + supported)
if [ ! -f ~/.no-hyprland ] && [ -z "$WAYLAND_DISPLAY" ] && [ "${XDG_VTNR:-0}" -eq 1 ] && [ -z "$DISPLAY" ] && [ -z "$SSH_CONNECTION" ]; then
  exec dbus-run-session start-hyprland
fi

# >>> coursier install directory >>>
export PATH="$PATH:/home/noah/.local/share/coursier/bin"
# <<< coursier install directory <<<

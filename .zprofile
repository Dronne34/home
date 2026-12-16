# Fontawesome scripts (le incarcam doar daca nu dau erori in zsh)
if [ -f "$HOME/.fontscripts" ]; then
  source "$HOME/.fontscripts"
fi

# Adaugare directoare in PATH
[ -d "$HOME/.local/share/applications" ] && PATH="$HOME/.local/share/applications:$PATH"
[ -d "$HOME/bin" ] && PATH="$HOME/bin:$PATH"
[ -d "$HOME/.local/bin" ] && PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/.local/shell" ] && PATH="$HOME/.local/shell:$PATH"
export PATH

# MPD daemon start
[ ! -s ~/.config/mpd/pid ] && mpd

# Pornire Hyprland pe TTY1
if [ -z "$WAYLAND_DISPLAY" ] && [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = "1" ]; then
  exec start-hyprland
fi

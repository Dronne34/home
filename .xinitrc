#!/usr/bin/env bash

# 1. Încarcă variabilele de sistem și sesiunea D-Bus
if [ -d /etc/X11/xinit/xinitrc.d ]; then
  for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
    [ -x "$f" ] && . "$f"
  done
  unset f
fi

# 2. Setări de sistem, rezoluție și culori
xrandr -s 1920x1080
[ -f ~/.Xresources ] && xrdb -merge ~/.Xresources
feh --bg-fill "$HOME/.config/screen/desktop.jpg" &

# 3. Agenți și servicii de fundal
[ -z "$SSH_AUTH_SOCK" ] && eval "$(ssh-agent -s)" >/dev/null
/usr/lib/mate-polkit/polkit-mate-authentication-agent-1 &
picom --config ~/.config/picom/picom.conf &
sxhkd &
dunst &
dwmblocks &

# 4. Economisire energie și blocare automată (5 minute)
xset s off -dpms
xautolock -time 5 -locker "$HOME/.local/bin/auto-suspend" -detectsleep &
"$HOME/.local/bin/caffeine" &

# 5. Curățare automată la ieșirea din Xorg
cleanup() {
  [ -n "$SSH_AGENT_PID" ] && kill "$SSH_AGENT_PID" 2>/dev/null
  kill $(jobs -p) 2>/dev/null
  rm -f /tmp/dwm_restart
}
trap cleanup EXIT

# 6. Pornește DWM în buclă controlată
touch /tmp/dwm_restart
while [ -f /tmp/dwm_restart ]; do
  dwm >/dev/null 2>&1
done

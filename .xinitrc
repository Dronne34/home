#!/usr/bin/env bash
# exec float "$@" | ${SHELL:-"/bin/sh"} &
# exec slstatus &
# xauth generate $DISPLAY
# exec xautolock -time 2 -notify 20 -notifier "brightness" &
# exec xautolock -locker lock -time 1 &
# exec conky -c ~/.config/conky/conky-blue.conf &
# exec /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
# xrandr --output eDP1 --brightness 1.2 &
# exec xset dpms 200 300 360 &
# exec xfce4-power-manager --daemon &
#xrandr --output eDP1 --brightness 1.2 &
#!/usr/bin/env bash
# exec float "$@" | ${SHELL:-"/bin/sh"} &
# exec slstatus &
# xauth generate $DISPLAY
# exec xautolock -time 2 -notify 20 -notifier "brightness" &
# exec xautolock -locker lock -time 1 &
# exec conky -c ~/.config/conky/conky-blue.conf &
# exec /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
# xrandr --output eDP1 --brightness 1.2 &
# exec xset dpms 200 300 360 &
# exec xfce4-power-manager --daemon &
#xrandr --output eDP1 --brightness 1.2 &

# 1. Setări de sistem, rezoluție și culori
xrandr -s 1920x1080
xrdb -merge ~/.Xresources
chmod u+x ~/.local/bin/*

# 2. Wallpaper-ul
feh --bg-fill "$HOME/.config/screen/desktop.jpg" &

# 3. Agenți și servicii de fundal
eval "$(ssh-agent -s)"
/usr/lib/mate-polkit/polkit-mate-authentication-agent-1 &
picom --config ~/.config/picom/picom.conf &
sxhkd &
dunst &
dwmblocks &

# 4. Economisire energie și blocare automată (1 min dim-screen + 4 min până la lock)
xset s 60 240
xss-lock -n "dim-screen" --transfer-sleep-lock -- betterlockscreen --lock blur &

# 5. Pornirea managerului de ferestre
exec dwm





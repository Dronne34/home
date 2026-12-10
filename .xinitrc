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
#!/bin/sh

# 1. Setări de sistem, rezoluție și culori (fără & ca să se termine înainte de restul)
xrandr -s 1920x1080
xrdb -merge ~/.Xresources
xset -dpms
chmod u+x ~/.local/bin/*

# 2. Wallpaper-ul (se pune DUPĂ xrandr)
feh --bg-fill "$HOME/.config/screen/desktop.jpg" &

# 3. Agenți și servicii de fundal
eval "$(ssh-agent -s)"
/usr/lib/mate-polkit/polkit-mate-authentication-agent-1 &
picom --config ~/.config/picom/picom.conf &
xautolock -locker "betterlockscreen --lock blur" -time 5 -notifier "dim-screen" -corners "0--0" -cornersize "200" -notify "240" -killtime 10 -killer "systemctl suspend" &
sxhkd &
dunst &
dwmblocks &
# ~/.local/bin/relaunch &

# 4. Pornirea managerului de ferestre (singurul cu exec)
exec dwm


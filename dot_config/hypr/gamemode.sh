#!/usr/bin/env sh
HYPRGAMEMODE=$(hyprctl getoption animations:enabled | awk 'NR==1{print $2}')
if [ "$HYPRGAMEMODE" = true ] ; then
    killall qs
    killall hyprpaper
    hyprctl eval 'hl.config({general = {gaps_in = 0, gaps_out = 0, border_size = 1}, decoration = {rounding = 0, shadow = {enabled = false}, blur = {enabled = false}}, animations = {enabled = false}})'
    hyprctl notify 1 5000 "rgb(40a02b)" "Gamemode [ON]"
    exit
else
    hyprctl reload
    hyprctl notify 1 5000 "rgb(d20f39)" "Gamemode [OFF]"
    hyprpaper &
    qs -d
    exit
fi
exit


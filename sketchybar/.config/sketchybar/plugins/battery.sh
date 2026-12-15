#!/bin/zsh
PCT=$(pmset -g batt | grep -Eo "\d+%" | cut -d% -f1)
[[ -z "$PCT" ]] && exit 0
if   (( PCT >= 90 )); then ICON=$'\uf240'
elif (( PCT >= 60 )); then ICON=$'\uf241'
elif (( PCT >= 30 )); then ICON=$'\uf242'
elif (( PCT >= 10 )); then ICON=$'\uf243'
else ICON=$'\uf244'; fi
pmset -g batt | grep -q 'AC Power' && ICON=$'\uf0e7'
sketchybar --set $NAME icon="$ICON" label="${PCT}%"

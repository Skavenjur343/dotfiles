#!/bin/zsh
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
if [[ "$1" == "$FOCUSED" ]]; then
  sketchybar --set $NAME background.color=0xff8fd3fe icon.color=0xff1b1d2b
else
  sketchybar --set $NAME background.color=0xff24283b icon.color=0xffeef1fb
fi

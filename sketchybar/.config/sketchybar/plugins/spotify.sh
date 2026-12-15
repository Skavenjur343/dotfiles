#!/bin/zsh
# Scroll over the song = change Spotify volume
if [[ "$SENDER" == "mouse.scrolled" ]]; then
  osascript -e "tell application \"Spotify\" to set sound volume to (sound volume + ($SCROLL_DELTA * 5))" 2>/dev/null
  exit 0
fi

STATE=$(osascript -e 'if application "Spotify" is running then tell application "Spotify" to return player state as string' 2>/dev/null)

if [[ "$STATE" == "playing" || "$STATE" == "paused" ]]; then
  INFO=$(osascript -e 'tell application "Spotify" to return (name of current track) & "  ·  " & (artist of current track)' 2>/dev/null)
  if [[ "$STATE" == "playing" ]]; then
    ICON=$'\uf001'; COLOR=0xfff7a8d0
  else
    ICON=$'\uf04c'; COLOR=0xff6b7394
  fi
  sketchybar --set spotify drawing=on icon="$ICON" icon.color=$COLOR label="$INFO" \
             --set spotify.prev drawing=on \
             --set spotify.next drawing=on
else
  sketchybar --set spotify drawing=off --set spotify.prev drawing=off --set spotify.next drawing=off
fi

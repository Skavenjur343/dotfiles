# Status bar (SketchyBar)

Config: `~/.config/sketchybar/sketchybarrc` · scripts in `plugins/`

## Clicks
| Where | Action |
|---|---|
| workspace number | go to that workspace |
| ⏮ / ⏭ | previous / next Spotify track |
| song title | play / pause |
| scroll on song title | Spotify volume |

Clicks near the top edge sometimes need a double-click (the hidden menu bar takes the first). Approach from below.

## Commands
```bash
sketchybar --reload
brew services restart sketchybar
sketchybar --query <item>                         # inspect an item
sketchybar --set sprite background.image.scale=0.5  # live-tweak, then copy into config
```

## Colours (0xAARRGGBB)
First two hex digits after `0x` = opacity: `ff` solid · `e6` 90% · `cc` 80% · `b3` 70%.

# Window tiling (AeroSpace)

Windows tile automatically. Config: `~/.config/aerospace/aerospace.toml`

## Focus and move
| Keys | Action |
|---|---|
| ⌥ H / J / K / L | focus left / down / up / right |
| ⌥ ⇧ H / J / K / L | move the window left / down / up / right |
| ⌥ Enter | open a new Kitty window |

## Layout
| Keys | Action |
|---|---|
| ⌥ / | toggle tiles: side-by-side ↔ stacked |
| ⌥ , | accordion mode (windows stacked like cards) |
| ⌥ F | fullscreen the focused tile (again to exit) |
| ⌥ ⇧ Space | float ↔ tile the focused window |
| ⌥ − | shrink the focused tile |
| ⌥ = | grow the focused tile |

## Workspaces
| Keys | Action |
|---|---|
| ⌃ ⌥ 1–5 | go to workspace 1–5 |
| ⌃ ⌥ ⇧ 1–5 | send focused window to workspace 1–5 |
| ⌥ Tab | jump back to the previous workspace |
| click a number in the bar | go to that workspace |

## Service mode
Press **⌥ ⇧ ;**, let go, then:

| Key | Action |
|---|---|
| Esc | reload config (and leave service mode) |
| R | reset/flatten the workspace layout |
| Backspace | ⚠️ close every window except the focused one |

Pressed it by accident? Hit **Esc**.

## Commands
```bash
aerospace reload-config              # most reliable way to apply config edits
aerospace list-windows --all         # find a lost window and its workspace
aerospace focus --window-id <id>     # jump to it
aerospace enable on                  # if tiling stops
open -a AeroSpace                    # if it isn't running
```

## Apps that always float
System Settings, Calculator (add more with `[[on-window-detected]]` blocks).

## Gaps
`[gaps]` in the config: `inner.*` between windows, `outer.top` clears SketchyBar. If a window shows through the bar, raise `outer.top`.

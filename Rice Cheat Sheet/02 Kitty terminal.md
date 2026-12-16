# Kitty terminal

Config: `~/.config/kitty/kitty.conf` · Theme: `shiny-sylveon.conf`

## Windows and tabs
| Keys | Action |
|---|---|
| ⌘ N | new Kitty window |
| ⌘ T | new tab |
| ⌘ W | close tab |
| ⌘ ⇧ W | close window |
| ⌘ Q | quit Kitty |
| ⌃ ⌘ F | fullscreen |
| ⌘ M | minimise |
| ⌃ ⌘ , | reload config |

## Handy kittens
```bash
kitty +kitten themes        # browse / switch colour themes
kitty +kitten choose-fonts  # pick a font (follow it through to save)
kitten show-key             # see what a key sends (exit: ⌃ D)
kitten icat image.png       # show an image in the terminal
kitty +list-fonts | grep -i jetbrains
```

## Notes
- Font: **JetBrainsMono Nerd Font Mono** (block between `BEGIN_KITTY_FONTS` / `END_KITTY_FONTS`).
- Title bar hidden (`hide_window_decorations`) → use the keys above instead of the traffic lights.
- Left Option = Alt for terminal shortcuts.

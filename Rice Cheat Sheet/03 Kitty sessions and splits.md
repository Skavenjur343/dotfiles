# Kitty sessions and splits

> [!note] Planned
> These keys work once the sessions block is added to `kitty.conf` and the session files exist in `~/.config/kitty/sessions/`.

Everything uses a **prefix**: press **⌃ S**, let go, then the second key.

## Sessions
| Keys | Action |
|---|---|
| ⌃S then S | pick a session from the list |
| ⌃S then A | switch between sessions already open |
| ⌃S then P | personal project |
| ⌃S then D | dotfiles |
| ⌃S then U | uni notes |

Opening a session that's already open just switches to it.

## Splits
| Keys | Action |
|---|---|
| ⌃S then V | split side by side |
| ⌃S then − | split top / bottom |
| ⌃S then H / J / K / L | move between splits |
| ⌃S then Z | zoom current split (again to unzoom) |
| ⌃S then X | close current split |

## Session file syntax
```
new_tab name
layout splits
cd ~/path/to/folder
launch --title main
launch --title shell --location=vsplit --bias=35
```
Copy a file in `~/.config/kitty/sessions/`, change `new_tab` and `cd`. ⌃S S lists every file in that folder.

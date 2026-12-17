# Kitty sessions and splits

Sessions replace tmux: several workspaces in one Kitty, each with its own tabs, splits and folder.
Session files: `~/.config/kitty/sessions/` · keys: end of `~/.config/kitty/kitty.conf`

Everything uses a **prefix**: press **⌃ S**, let go, then the second key.

## Sessions
| Keys | Action |
|---|---|
| ⌃S then S | pick a session from the list |
| ⌃S then A | switch between sessions already open |
| ⌃S then P | personal project |
| ⌃S then D | dotfiles (shell + `git status`) |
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

## Session files
| File | Opens |
|---|---|
| `personal-project.kitty-session` | Personal Project folder: main shell + narrow shell on the right |
| `dotfiles.kitty-session` | `~/dotfiles`: shell + `git status` |
| `uni.kitty-session` | `~/Documents/Uni/Notes`: one shell |

## Session file syntax
```
new_tab name
layout splits
cd ~/path/to/folder
launch --title main
launch --title shell --location=vsplit --bias=35
launch --title git --location=vsplit zsh -ic 'git status; exec zsh'
```
- `new_tab`: starts a tab (several blocks = several tabs)
- `cd`: folder for the windows after it (spaces in the path are fine, no quotes)
- `launch`: a window; `--location=vsplit` / `hsplit` places it as a split, `--bias` sets its size in %
- `zsh -ic '<cmd>; exec zsh'`: run a command, then stay in a shell

## Adding a session
```bash
cd ~/.config/kitty/sessions
cp uni.kitty-session new-thing.kitty-session    # then edit new_tab and cd
```
It appears in **⌃S then S** straight away. For a direct key, add to `kitty.conf`:
```
map ctrl+s>n goto_session ~/.config/kitty/sessions/new-thing.kitty-session
```
then reload Kitty with **⌃ ⌘ ,**.

## Later: Claude Code session
Install with `brew install --cask claude-code`, then in `personal-project.kitty-session` change the `main` line to:
```
launch --title claude zsh -ic 'claude; exec zsh'
```

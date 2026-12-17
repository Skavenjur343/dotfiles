# Shell and CLI tools

## Shortcuts
| Keys | Action |
|---|---|
| ⌃ R | fuzzy search command history (fzf) |
| ⌃ T | fuzzy find a file and paste its path |
| → | accept the grey autosuggestion |

## Aliases
| Type | Runs |
|---|---|
| `ls` | eza with icons, folders first |
| `ll` | long list with git status |
| `tree` | tree view, 2 levels |
| `cat file` | bat (syntax highlighted) |
| `\cat`, `\ls` | the original command, skipping the alias |

## zoxide
`cd` remembers folders: after visiting once, `cd dot` jumps to `~/dotfiles` from anywhere.

## Prompt symbols (Starship, after the branch)
| Symbol | Meaning |
|---|---|
| `!` | modified files |
| `?` | untracked files |
| `+` | staged, not committed |
| `✘` | deleted |
| `⇡` / `⇣` | unpushed / unpulled commits |
| `$` | stash |
| pink ❯ / rose ❯ | last command succeeded / failed |

## Other
```bash
fastfetch          # system info + Sylveon logo
source ~/.zshrc    # reload shell config
```

## Pasting commands
`setopt interactive_comments` (in `.zshrc`) lets pasted lines starting with `#` act as comments instead of giving `command not found: #`.

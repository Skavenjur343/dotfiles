# Dotfiles and maintenance

Everything lives in `~/dotfiles`, linked into place with GNU Stow.

## Save changes
```bash
cd ~/dotfiles && git status
git add -A && git commit -m "what changed" && git push
```

## Add a new app's config
```bash
mkdir -p ~/dotfiles/<app>/.config
mv ~/.config/<app> ~/dotfiles/<app>/.config/
cd ~/dotfiles && stow <app>      # undo: stow -D <app>
```

## Homebrew
```bash
brew bundle dump --force    # save installed apps to Brewfile
brew bundle                 # reinstall everything (new Mac)
brew trust <tap>            # allow a third-party tap
```

## macOS tweaks
`~/dotfiles/macos.sh`: re-run it to reapply. Undo a line with `defaults delete <domain> <key>`.

## Reload everything
| Tool | Command |
|---|---|
| AeroSpace | `aerospace reload-config` |
| SketchyBar | `sketchybar --reload` |
| Kitty | ⌃ ⌘ , |
| zsh | `source ~/.zshrc` |
| Starship | automatic on next prompt |

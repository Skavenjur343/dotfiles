#!/bin/bash
# Finder: show hidden files, path bar, status bar, file extensions
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Dock: auto-hide instantly
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.3

# Faster key repeat (log out/in to apply)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Screenshots into their own folder
mkdir -p ~/Pictures/Screenshots
defaults write com.apple.screencapture location ~/Pictures/Screenshots

killall Finder Dock SystemUIServer

# --- Step 1 additions ---
# Dock: no recent apps, smaller, scale minimise effect, no bounce
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -int 40
defaults write com.apple.dock mineffect -string scale
defaults write com.apple.dock launchanim -bool false

# Snappier UI: fewer window animations
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# Spaces/Mission Control (recommended before AeroSpace)
defaults write com.apple.dock mru-spaces -bool false        # don't reorder Spaces
defaults write com.apple.dock expose-group-apps -bool true  # group windows by app
defaults write com.apple.spaces spans-displays -bool true   # one Space across displays (log out to apply)

# Finder: list view by default, folders first, search current folder
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Turn off autocorrect-style annoyances
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

killall Finder Dock SystemUIServer

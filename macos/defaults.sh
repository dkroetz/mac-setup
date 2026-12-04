#!/usr/bin/env zsh
# Applies the macOS preferences that can be set without sudo or System Settings.
# Safe to re-run. Remaining manual steps are listed in system_settings/README.md.
set -euo pipefail

# --- Global ---
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write NSGlobalDomain com.apple.mouse.scaling -float 1.5

# --- Keyboard: Fn key does nothing, no dictation prompt ---
defaults write com.apple.HIToolbox AppleFnUsageType -int 3
defaults write com.apple.HIToolbox AppleDictationAutoEnable -int 0

# --- Finder ---
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "clmv"
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
defaults write com.apple.finder NewWindowTarget -string "PfHm"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/"
defaults write com.apple.finder ShowRecentTags -bool false
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false

# --- Dock & Mission Control ---
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock tilesize -int 53
defaults write com.apple.dock mru-spaces -bool false
defaults write com.apple.dock showMissionControlGestureEnabled -bool true
defaults write com.apple.dock showLaunchpadGestureEnabled -bool false
defaults write com.apple.dock wvous-br-corner -int 14   # bottom-right hot corner: Quick Note

# --- Desktop & Stage Manager ---
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false
defaults write com.apple.WindowManager HideDesktop -bool true

# --- Trackpad: tap to click ---
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# --- Menu bar: always show Sound ---
defaults -currentHost write com.apple.controlcenter Sound -int 18
defaults write com.apple.controlcenter "NSStatusItem VisibleCC Sound" -bool true

# --- Screenshots ---
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"

killall Finder Dock SystemUIServer ControlCenter 2>/dev/null || true
print "Done. Some trackpad settings apply after logging out and back in."

# Set up this Mac

## Ask the owner

Confirm the Git name and email for this Mac. Ask which App Store apps they
want (Amphetamine, Bear, Bitwarden, Things, NordVPN) and what to skip from the
[Brewfile](Brewfile) or [macOS preferences](#apply-macos-preferences). Use any
choices already supplied throughout installation, configuration, and verification.

Work as the owner in Zsh. Copy files from [config/](config/) to matching paths
under `~`, creating directories as needed. Merge with existing settings and
ask before replacing a conflicting customization. Leave passwords and system
dialogs to the owner while continuing independent steps.

## Install tools and apps

1. Check for Xcode Command Line Tools with `xcode-select -p`. If missing, run
   `xcode-select --install` and wait for installation to finish.
2. Install [Homebrew](https://docs.brew.sh/Installation) if missing. Apply
   [the login profile](config/.zprofile) and load Homebrew into the current shell.
3. Check for apps already installed outside Homebrew, including the agent itself.
   If you find any or the owner skipped items, omit those entries from a temporary
   copy of the Brewfile. Run `brew bundle install --no-upgrade --file=<path>`
   with the selected Brewfile.

## Configure the shell and tools

- **Zsh.** Install [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) unattended
  if missing, preserving the existing shell config. Read `plugins=(...)` in
  [.zshrc](config/.zshrc). Use bundled or installed plugins directly. For each
  missing plugin, follow its official GitHub instructions for Oh My Zsh.
  Apply `.zshrc` and [starship.toml](config/.config/starship.toml), omitting
  initialization for skipped tools from the local copy. Create `~/Developer/repos`
  for the `repos` alias and `~/.hushlogin` for quiet logins.
- **Node.** Run `vp` after applying the shell config and complete its first-run setup.
- **Docker.** Apply [config.json](config/.docker/config.json) for Colima, the
  Homebrew CLI plugins, and Keychain credentials. Preserve existing credential
  and context entries. Set `~/.docker/config.json` permissions to `600`.
- **Git.** Apply [.gitconfig](config/.gitconfig) and [.gitignore](config/.gitignore).
  Set `user.name` and `user.email` with `git config --global` using the owner's choices.

## Apply macOS preferences

Apply the selected settings. Some take effect after logout or restart.

```shell
defaults write -g AppleInterfaceStyle -string Dark

defaults write -g InitialKeyRepeat -int 15
defaults write -g KeyRepeat -int 2
defaults write -g AppleWindowTabbingMode -string always

defaults write -g NSQuitAlwaysKeepsWindows -bool false
defaults write com.apple.WindowManager EnableTilingByEdgeDrag -bool false
defaults write com.apple.WindowManager EnableTilingOptionAccelerator -bool false
defaults write com.apple.WindowManager EnableTopTilingByEdgeDrag -bool false

defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock no-bouncing -bool true
defaults write com.apple.dock tilesize -int 60
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock show-process-indicators -bool false
defaults write com.apple.dock magnification -bool true
defaults write com.apple.dock largesize -int 70

defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string clmv
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder FXRemoveOldTrashItems -bool true
defaults write com.apple.finder _FXSortFoldersFirstOnDesktop -bool true
defaults write com.apple.finder NewWindowTarget -string PfHm
defaults write com.apple.finder NewWindowTargetPath -string "file://${HOME}/"

defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 0

killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true
```

## Verify and hand off

Install the selected App Store apps with the owner's help for sign-in or purchase
approval. In a fresh interactive login shell (`zsh -il`), verify the agreed setup:

- Homebrew is on PATH and the selected packages and apps are installed.
- The prompt and plugins load without errors, `repos` opens `~/Developer/repos`,
  and `z` and `zi` resolve.
- The global Git name and email match the owner's choices.
- `vp --version` and `node --version` succeed.
- Start Colima if needed. Check `docker info`, `docker buildx version`, and
  `docker compose version`.

Report readiness, failed checks, and pending steps. Remind the owner to restart
once setup is complete.

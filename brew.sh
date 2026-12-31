#!/usr/bin/env zsh

# Install command-line tools using Homebrew.

# Make sure we’re using the latest Homebrew.
brew update

# Upgrade any already-installed formulae.
brew upgrade

# Save Homebrew’s installed location.
BREW_PREFIX=$(brew --prefix)

# Install GNU core utilities (those that come with macOS are outdated).
# Don’t forget to add `$(brew --prefix coreutils)/libexec/gnubin` to `$PATH`.
brew install coreutils
if [[ ! -e "$BREW_PREFIX/bin/sha256sum" && ! -L "$BREW_PREFIX/bin/sha256sum" ]]; then
    ln -s "$BREW_PREFIX/bin/gsha256sum" "$BREW_PREFIX/bin/sha256sum"
fi

# Install GNU `find`, `locate`, `updatedb`, and `xargs`, `g`-prefixed.
brew install findutils

# Install GNU `sed`, overwriting the built-in `sed`.
brew install gnu-sed

# Install the latest version of zsh.
brew install zsh

# Switch to using brew-installed zsh as default shell.
if ! fgrep -q "${BREW_PREFIX}/bin/zsh" /etc/shells; then
  echo "${BREW_PREFIX}/bin/zsh" | sudo tee -a /etc/shells;
  chsh -s "${BREW_PREFIX}/bin/zsh";
fi;

# Install Oh My Zsh.
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install useful binaries.
brew install asimov
brew install exiftool
brew install git
brew install mackup
brew install mas
brew install node
brew install nvm
brew install rename
brew install starship
brew install tailscale
brew install tlrc
brew install trash
brew install tree
brew install wget

# Install Cask binaries.
brew install --cask 1password
brew install --cask appcleaner
brew install --cask brave-browser
brew install --cask chatgpt
brew install --cask craft
brew install --cask discord
brew install --cask dropbox
brew install --cask flux-app
brew install --cask font-monaspace
brew install --cask gpg-suite
brew install --cask grok-build-app
brew install --cask homerow
brew install --cask httpie-desktop
brew install --cask iina
brew install --cask imageoptim
brew install --cask iterm2
brew install --cask jordanbaird-ice
brew install --cask raycast
brew install --cask shottr
brew install --cask slack
brew install --cask tailscale-app
brew install --cask telegram

# Remove outdated versions from the cellar.
brew cleanup

# Run services.
sudo brew services start asimov

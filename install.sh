#!/usr/bin/env bash
# Set up a new Mac: Homebrew, packages, symlinks, tmux plugins. Safe to re-run.
#   git clone https://github.com/szakos04/dotfiles.git ~/.dotfiles && ~/.dotfiles/install.sh
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --no-upgrade --file=Brewfile

# ~/.config must be a real directory, or stow links the whole thing into this repo.
# Stow refuses to overwrite existing files; move those aside if it complains.
mkdir -p ~/.config
stow --restow --target="$HOME" */

# tmux plugins
tpm=~/.tmux/plugins/tpm
[ -d "$tpm" ] || git clone --depth 1 https://github.com/tmux-plugins/tpm "$tpm"
# TPM clones with a dummy login; blank the credential helper so it isn't saved to the keychain
GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=credential.helper GIT_CONFIG_VALUE_0= "$tpm/bin/install_plugins"

echo "Done. Open a new terminal; Neovim installs its plugins on first launch."

#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required. Install it from https://brew.sh, then rerun this script."
  exit 1
fi

echo "Installing command line tools from Brewfile..."
brew bundle --file="$SCRIPT_DIR/Brewfile"

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  echo "Installing Oh My Zsh..."
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [[ -e "$HOME/.zshrc" && ! -e "$HOME/.zshrc.before-mac-shell-setup" ]]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.before-mac-shell-setup"
fi
cp "$SCRIPT_DIR/zshrc" "$HOME/.zshrc"

if [[ -e "$HOME/.bash_profile" && ! -e "$HOME/.bash_profile.before-mac-shell-setup" ]]; then
  cp "$HOME/.bash_profile" "$HOME/.bash_profile.before-mac-shell-setup"
fi
cp "$SCRIPT_DIR/bash_profile" "$HOME/.bash_profile"

echo "Done. Open a new terminal or run: source ~/.zshrc"
echo "For Bash, run: source ~/.bash_profile"
echo "Review the backed up shell configuration files if they were created."
echo "Java versions, Conda environments, credentials, and GUI apps are not migrated by this script."

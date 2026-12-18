#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v brew >/dev/null 2>&1; then
  for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$brew_path" ]]; then
      eval "$("$brew_path" shellenv)"
      break
    fi
  done
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew installation did not finish. Install Command Line Tools if prompted, then rerun this script."
  exit 1
fi

echo "Installing command line tools from Brewfile..."
brew bundle --file="$SCRIPT_DIR/Brewfile"

ITERM_APP=""
for app_path in /Applications/iTerm.app "$HOME/Applications/iTerm.app"; do
  if [[ -d "$app_path" ]]; then
    ITERM_APP="$app_path"
    break
  fi
done

if [[ -z "$ITERM_APP" ]]; then
  echo "iTerm2 app is missing after brew bundle. Installing it explicitly..."
  if brew list --cask --versions iterm2 >/dev/null 2>&1; then
    brew reinstall --cask iterm2
  else
    brew install --cask iterm2
  fi
fi

if [[ -d /Applications/iTerm.app ]]; then
  ITERM_APP="/Applications/iTerm.app"
elif [[ -d "$HOME/Applications/iTerm.app" ]]; then
  ITERM_APP="$HOME/Applications/iTerm.app"
else
  echo "iTerm2 installation completed but iTerm.app was not found in Applications."
  exit 1
fi
echo "Installed iTerm2 at: $ITERM_APP"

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

ITERM_PREFS="$SCRIPT_DIR/iterm2/com.googlecode.iterm2.plist"
if [[ -f "$ITERM_PREFS" ]]; then
  if defaults export com.googlecode.iterm2 "$HOME/com.googlecode.iterm2.before-mac-shell-setup.plist" >/dev/null 2>&1; then
    echo "Backed up existing iTerm settings to ~/com.googlecode.iterm2.before-mac-shell-setup.plist"
  fi
  defaults import com.googlecode.iterm2 "$ITERM_PREFS"
  echo "Imported iTerm profiles and preferences. Restart iTerm2 to load them."
fi

echo "Done. Open a new terminal or run: source ~/.zshrc"
echo "For Bash, run: source ~/.bash_profile"
echo "Restart iTerm2 if it was already open."
echo "Review the backed up shell configuration files if they were created."
echo "Java versions, Conda environments, credentials, and other GUI apps are not migrated by this script."

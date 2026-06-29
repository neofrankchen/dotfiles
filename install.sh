#!/bin/zsh

set -e

echo "=================================="
echo " Dotfiles Installer v2"
echo "=================================="

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# 1. Check macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
  echo "This installer is for macOS only."
  exit 1
fi

# 2. Install Homebrew if missing
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Homebrew already installed."
fi

# 3. Load Homebrew environment
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# 4. Install packages with Brewfile
if [[ -f "$DOTFILES_DIR/Brewfile" ]]; then
  echo "Installing Homebrew packages from Brewfile..."
  brew bundle --file="$DOTFILES_DIR/Brewfile"
else
  echo "Brewfile not found. Skipping Homebrew package installation."
fi

# 5. Install Oh My Zsh if missing
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  echo "Installing Oh My Zsh..."
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "Oh My Zsh already installed."
fi

# 6. Backup existing configs
timestamp=$(date +"%Y%m%d_%H%M%S")

backup_file() {
  local file="$1"
  if [[ -f "$HOME/$file" ]]; then
    cp "$HOME/$file" "$HOME/$file.backup.$timestamp"
    echo "Backed up $HOME/$file"
  fi
}

backup_file ".zshrc"
backup_file ".p10k.zsh"
backup_file ".gitconfig"

# 7. Copy config files
echo "Copying config files..."

if [[ -f "$DOTFILES_DIR/config/.zshrc" ]]; then
  cp "$DOTFILES_DIR/config/.zshrc" "$HOME/.zshrc"
fi

if [[ -f "$DOTFILES_DIR/config/.p10k.zsh" ]]; then
  cp "$DOTFILES_DIR/config/.p10k.zsh" "$HOME/.p10k.zsh"
fi

if [[ -f "$DOTFILES_DIR/config/.gitconfig" ]]; then
  cp "$DOTFILES_DIR/config/.gitconfig" "$HOME/.gitconfig"
fi

# 8. Configure iTerm2 preferences if available
if [[ -d "$DOTFILES_DIR/iterm2" ]]; then
  echo "Configuring iTerm2 preferences folder..."
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES_DIR/iterm2"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
fi

echo
echo "=================================="
echo " Installation complete!"
echo "=================================="
echo "Please restart iTerm2 or run:"
echo "source ~/.zshrc"

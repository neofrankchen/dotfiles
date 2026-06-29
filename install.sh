#!/bin/zsh

set -e

echo "=== Dotfiles Installer ==="

# 1. Check macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
  echo "This script is for macOS only."
  exit 1
fi

# 2. Install Homebrew if missing
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "Homebrew already installed."
fi

# 3. Load Homebrew path
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# 4. Install packages
if [[ -f brew-packages.txt ]]; then
  echo "Installing Homebrew packages..."
  while read package; do
    [[ -z "$package" ]] && continue
    brew list "$package" >/dev/null 2>&1 || brew install "$package"
  done < brew-packages.txt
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

if [[ -f "$HOME/.zshrc" ]]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$timestamp"
fi

if [[ -f "$HOME/.p10k.zsh" ]]; then
  cp "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.backup.$timestamp"
fi

# 7. Copy dotfiles
echo "Copying dotfiles..."
cp .zshrc "$HOME/.zshrc"
cp .p10k.zsh "$HOME/.p10k.zsh"

# 8. Done
echo
echo "Installation complete!"
echo "Please restart iTerm2 or run:"
echo "source ~/.zshrc"

#!/bin/zsh

set -e

echo "=================================="
echo " Dotfiles Backup"
echo "=================================="

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "Backing up config files..."

cp "$HOME/.zshrc" "$DOTFILES_DIR/config/.zshrc"
cp "$HOME/.p10k.zsh" "$DOTFILES_DIR/config/.p10k.zsh"

if [[ -f "$HOME/.gitconfig" ]]; then
  cp "$HOME/.gitconfig" "$DOTFILES_DIR/config/.gitconfig"
fi

echo "Updating Brewfile..."

if command -v brew >/dev/null 2>&1; then
  brew bundle dump --force --file="$DOTFILES_DIR/Brewfile"
else
  echo "Homebrew not found. Skipping Brewfile update."
fi

cd "$DOTFILES_DIR"

echo
echo "Current git status:"
git status --short

echo
echo "Backup complete."
echo "Review changes, then commit manually:"
echo "git add ."
echo "git commit -m \"Update dotfiles backup\""
echo "git push"

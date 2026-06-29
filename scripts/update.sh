#!/bin/zsh

set -e

echo "=================================="
echo " Dotfiles Update"
echo "=================================="

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

cd "$DOTFILES_DIR"

echo "Updating dotfiles repository..."
git pull

echo
echo "Updating Homebrew..."
if command -v brew >/dev/null 2>&1; then
  brew update
  brew upgrade
  brew cleanup
else
  echo "Homebrew not found. Skipping Homebrew update."
fi

echo
echo "Running doctor check..."
if [[ -x "$DOTFILES_DIR/scripts/doctor.sh" ]]; then
  "$DOTFILES_DIR/scripts/doctor.sh"
else
  echo "doctor.sh not found or not executable."
fi

echo
echo "Update complete."

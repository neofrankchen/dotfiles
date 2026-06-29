#!/bin/zsh

echo "=================================="
echo " Dotfiles Doctor"
echo "=================================="

check_command() {
  local name="$1"
  local command="$2"

  if command -v "$command" >/dev/null 2>&1; then
    echo "✓ $name"
  else
    echo "✗ $name missing"
  fi
}

check_file() {
  local name="$1"
  local file="$2"

  if [[ -f "$file" ]]; then
    echo "✓ $name"
  else
    echo "✗ $name missing"
  fi
}

check_dir() {
  local name="$1"
  local dir="$2"

  if [[ -d "$dir" ]]; then
    echo "✓ $name"
  else
    echo "✗ $name missing"
  fi
}

check_command "Homebrew" "brew"
check_command "Git" "git"
check_command "zoxide" "zoxide"
check_command "eza" "eza"
check_command "fzf" "fzf"

check_dir "Oh My Zsh" "$HOME/.oh-my-zsh"

if command -v brew >/dev/null 2>&1; then
  P10K="$(brew --prefix powerlevel10k 2>/dev/null)/share/powerlevel10k/powerlevel10k.zsh-theme"
  if [[ -f "$P10K" ]]; then
    echo "✓ Powerlevel10k"
  else
    echo "✗ Powerlevel10k missing"
  fi
else
  echo "✗ Powerlevel10k unchecked because Homebrew is missing"
fi

check_file ".zshrc" "$HOME/.zshrc"
check_file ".p10k.zsh" "$HOME/.p10k.zsh"
check_file ".gitconfig" "$HOME/.gitconfig"

if system_profiler SPFontsDataType 2>/dev/null | grep -qi "Meslo"; then
  echo "✓ Meslo Nerd Font"
else
  echo "✗ Meslo Nerd Font missing"
fi

echo
echo "Doctor check complete."

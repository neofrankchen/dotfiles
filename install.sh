#!/bin/zsh

echo “==================================”
echo “Installing Homebrew packages…”
echo “==================================”

while read package
do
brew install “$package”
done < brew-packages.txt

echo
echo “==================================”
echo “Copying configuration files…”
echo “==================================”

cp .zshrc ~/.zshrc
cp .p10k.zsh ~/.p10k.zsh

echo
echo “Reloading zsh…”

source ~/.zshrc

echo
echo “Done!”

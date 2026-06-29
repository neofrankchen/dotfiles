# Dotfiles

My personal macOS development environment configuration.

This repository is used to restore my terminal, shell, Homebrew packages, Git settings, and iTerm2-related setup on a new Mac.

## Features

- Zsh configuration
- Oh My Zsh
- Powerlevel10k
- Homebrew packages managed by Brewfile
- Git configuration
- iTerm2 preference folder
- Environment health check
- Backup script
- Update script

## Project Structure

```text
dotfiles
├── Brewfile
├── README.md
├── install.sh
├── config
│   ├── .zshrc
│   ├── .p10k.zsh
│   └── .gitconfig
├── iterm2
└── scripts
    ├── backup.sh
    ├── doctor.sh
    └── update.sh

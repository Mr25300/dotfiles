#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

if [[ ! -d "$CONFIG_DIR" ]]; then
    mkdir -p "$CONFIG_DIR"
fi

if [[ ! -d "$DOTFILES_DIR" ]]; then
    echo "Could not find zsh dotfiles directory"
    exit 1
fi

ln -sfn "$DOTFILES_DIR/.zshenv" "$HOME/.zshenv"
ln -sfn "$DOTFILES_DIR/env.zsh" "$CONFIG_DIR/env.zsh"
ln -sfn "$DOTFILES_DIR/.zshrc" "$CONFIG_DIR/.zshrc"
# Make sure p10k setup doesn't overwrite this symlink and writes to the link target instead
ln -sfn "$DOTFILES_DIR/p10k.zsh" "$CONFIG_DIR/p10k.zsh"

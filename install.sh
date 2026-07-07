#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"

echo "🔍 Определение ОС: $OS"

if [ "$OS" = "Darwin" ]; then
    echo "🍎 macOS: Установка через Homebrew..."
    brew install neovim tmux git ripgrep
    brew install --cask wezterm
fi

echo "🔗 Создание симлинков..."
mkdir -p "$HOME/.config"
ln -sf "$DIR/nvim" "$HOME/.config/nvim"
ln -sf "$DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
ln -sf "$DIR/wezterm/wezterm.lua" "$HOME/.wezterm.lua"

echo "✅ Готово! Конфиги связаны."
EOF

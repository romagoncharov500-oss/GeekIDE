#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"

echo "🔍 Определение ОС: $OS"

if [ "$OS" = "Darwin" ]; then
    echo "🍎 macOS: Установка через Homebrew..."
    brew install neovim tmux git ripgrep
    brew install --cask wezterm
elif [ "$OS" = "Linux" ]; then
    echo "🐧 Linux (WSL/Ubuntu): Установка через apt..."
    sudo apt update && sudo apt install -y neovim tmux git gcc g++ python3 python3-pip ripgrep
    
    # Добавляем репозиторий WezTerm для Ubuntu
    curl -fsSL https://apt.fury.io/wez/gpg.key | sudo gpg --dearmor -o /usr/share/keyrings/wezterm-fury.gpg
    echo "deb [signed-by=/usr/share/keyrings/wezterm-fury.gpg] https://apt.fury.io/wez/ * *" | sudo tee /etc/apt/sources.list.d/wezterm.list
    sudo apt update && sudo apt install -y wezterm
fi

echo "🔗 Создание симлинков..."
mkdir -p "$HOME/.config"
ln -sf "$DIR/nvim" "$HOME/.config/nvim"
ln -sf "$DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
ln -sf "$DIR/wezterm/wezterm.lua" "$HOME/.wezterm.lua"

echo "✅ Готово! Конфиги связаны."
EOF

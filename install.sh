#!/bin/bash
echo "🚀 Starting Neovim Linux Setup..."

# 1. Install Dependencies (Debian/Ubuntu)
echo "Installing dependencies..."
sudo apt-get update
sudo apt-get install -y neovim git ripgrep fd-find gcc make unzip nodejs python3 python3-venv python3-pip npm fzf

# 2. Install Provider Bridges
echo "Setting up Python and Node.js bridges..."
pip3 install neovim
sudo npm install -g neovim prettier

# 3. Create the Symlink
echo "Linking configuration..."
TARGET_DIR="$HOME/.config/nvim"
if [ -d "$TARGET_DIR" ] || [ -L "$TARGET_DIR" ]; then
  rm -rf "$TARGET_DIR"
fi
ln -s "$(pwd)" "$TARGET_DIR"

echo "✅ Setup Complete! You can now launch 'nvim'."

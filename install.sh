#!/usr/bin/env bash

set -e

DOTFILES_DIR="$HOME/dotfiles"

echo "Setting up symlinks..."

link() {
  local src="$DOTFILES_DIR/$1"
  local dest="$HOME/$2"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "  ↳ Removing existing $dest"
    rm -rf "$dest"
  fi

  echo "  ↳ Linking $dest → $src"
  ln -s "$src" "$dest"
}

# zsh
link "zsh/.zshrc" ".zshrc"

# nvim
#link "nvim" ".config/nvim"

# git
#link "git/.gitconfig" ".gitconfig"

echo "Done"

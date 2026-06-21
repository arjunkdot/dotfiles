#!/bin/bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "Symlinking dotfiles from $DOTFILES to $HOME..."

link_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    rm -rf "$dst"
  fi
  ln -sf "$src" "$dst"
  echo "  $dst -> $src"
}

link_file "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES/zsh/.zshenv" "$HOME/.zshenv"
link_file "$DOTFILES/git/.gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES/profile/.profile" "$HOME/.profile"
link_file "$DOTFILES/homebrew/Brewfile" "$HOME/Brewfile"
link_file "$DOTFILES/ghostty/config.ghostty" "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"

link_file "$DOTFILES/mise/config.toml" "$HOME/.config/mise/config.toml"
link_file "$DOTFILES/goose/config.yaml" "$HOME/.config/goose/config.yaml"

link_file "$DOTFILES/nvim" "$HOME/.config/nvim"
link_file "$DOTFILES/zed" "$HOME/.config/zed"

echo "Done. Restart your shell or run 'source ~/.zshrc' to apply changes."

#!/usr/bin/env bash
set -euo pipefail

# Absolute path to dotfiles directory
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# link <path in repo> <destination>
link() {
  local src="$DOTFILES/$1"
  local dest="$2"

  if [ ! -e "$src" ]; then
    echo "Skipping: $src not found" >&2
    return
  fi

  mkdir -p "$(dirname "$dest")"

  # Back up an existing files
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup="$dest.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "Backed up $dest -> $backup"
  fi

  ln -sfn "$src" "$dest"
  echo "Linked $dest -> $src"
}

link .tmux.conf  "$HOME/.tmux.conf"

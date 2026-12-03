#!/usr/bin/env bash
# Bootstraps a new Mac: Homebrew, packages, then symlinks every config into place.
set -euo pipefail
DOTS="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

if ! command -v brew >/dev/null; then
  echo "==> Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

echo "==> Installing packages from Brewfile"
brew bundle --file="$DOTS/Brewfile"

# Each top-level folder is a "package" whose contents mirror $HOME.
link_package() {
  local pkg="$DOTS/$1"
  (cd "$pkg" && find . -type f ! -name .DS_Store | sed 's|^\./||') | while read -r rel; do
    local src="$pkg/$rel" dst="$HOME/$rel"
    mkdir -p "$(dirname "$dst")"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then continue; fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      mv "$dst" "$BACKUP/$rel"
      echo "    backed up ~/$rel -> $BACKUP/$rel"
    fi
    ln -s "$src" "$dst"
    echo "    linked ~/$rel"
  done
}

echo "==> Linking configs"
for pkg in kitty nvim tmux zsh git; do link_package "$pkg"; done

if [ ! -f "$HOME/.gitconfig.local" ]; then
  read -rp "Git name: " gn; read -rp "Git email: " ge
  printf '[user]\n\tname = %s\n\temail = %s\n' "$gn" "$ge" > "$HOME/.gitconfig.local"
fi

echo "==> Bootstrapping Neovim plugins (LazyVim)"
nvim --headless "+Lazy! sync" +qa || true

echo "Done. Restart your terminal (open kitty)."

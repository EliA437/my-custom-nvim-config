#!/usr/bin/env bash
# Bootstraps a new Mac: Homebrew, packages, then symlinks every config into place.
set -euo pipefail
# Usage: ./install.sh [--link-only]   (link-only skips Homebrew, packages and plugin sync)
LINK_ONLY=0; [ "${1:-}" = "--link-only" ] && LINK_ONLY=1
DOTS="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

if [ "$LINK_ONLY" = 0 ]; then
if ! command -v brew >/dev/null; then
  echo "==> Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)" && break; done

echo "==> Installing packages from Brewfile"
brew bundle --file="$DOTS/Brewfile"
fi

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

# Apply the saved theme (default: glass-grass) so kitty's active-theme.conf exists.
[ -f "$HOME/.config/kitty/active-theme.conf" ] || "$HOME/.local/bin/theme" "$(cat "$HOME/.config/dotfiles-theme" 2>/dev/null || echo glass-grass)"

if [ ! -f "$HOME/.gitconfig.local" ]; then
  read -rp "Git name: " gn; read -rp "Git email: " ge
  printf '[user]\n\tname = %s\n\temail = %s\n' "$gn" "$ge" > "$HOME/.gitconfig.local"
fi

if [ "$LINK_ONLY" = 0 ]; then
  echo "==> Bootstrapping Neovim plugins (LazyVim)"
  nvim --headless "+Lazy! sync" +qa || true
fi

echo "Done. Restart your terminal (open kitty)."

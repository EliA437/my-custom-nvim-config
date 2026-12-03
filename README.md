# dotfiles

My macOS terminal setup: **kitty** + **tmux** + **Neovim (LazyVim)** + zsh, installable with one command.

## What's inside

| Folder | Links to | Notes |
|---|---|---|
| `kitty/` | `~/.config/kitty/` | One Dark theme; launches straight into tmux |
| `tmux/` | `~/.tmux.conf` | Mouse, pbcopy selection, Alt+arrow panes, minimal UI |
| `nvim/` | `~/.config/nvim/` | LazyVim with custom plugins/dashboard |
| `zsh/` | `~/.zshrc`, `~/.zprofile` | Minimal prompt, PATH, aliases |
| `git/` | `~/.gitconfig` | Identity kept out of the repo (`~/.gitconfig.local`) |
| `Brewfile` | | Every tool and font the setup needs |

## Install (new Mac, Apple Silicon)

```sh
xcode-select --install          # git + compilers
git clone https://github.com/<your-username>/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

The script installs Homebrew (if missing), runs `brew bundle`, symlinks each config into
place (existing files are moved to `~/.dotfiles-backup/<timestamp>/`), asks for your git
name/email, and syncs Neovim plugins.

Because configs are symlinks, editing `~/.tmux.conf` etc. edits the repo. Commit and push to sync.

## Notes

- The Neovim start-screen animation frames (~320 MB) are not tracked; the animation is disabled by default.
- Paths assume Homebrew at `/opt/homebrew` (Apple Silicon).

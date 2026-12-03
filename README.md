# my-custom-nvim-config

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
git clone https://github.com/EliA437/my-custom-nvim-config.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

The script installs Homebrew (if missing), runs `brew bundle`, symlinks each config into
place (existing files are moved to `~/.dotfiles-backup/<timestamp>/`), asks for your git
name/email, and syncs Neovim plugins.

Because configs are symlinks, editing `~/.tmux.conf` etc. edits the repo. Commit and push to sync.

## Notes

- Optional: put your own ASCII banner in `~/.config/nvim/dashboard-header.txt` to replace the LazyVim start-screen header (the file is git-ignored).

- The Neovim start-screen animation frames (~320 MB) are not tracked; the animation is disabled by default.
- macOS only. Machine-specific bits in the zsh files (Java, Haskell, Python paths) are guarded, so they do nothing if those tools are absent.
- Want only some of it? Use the files directly, or run `./install.sh --link-only` to skip Homebrew and plugin installs.

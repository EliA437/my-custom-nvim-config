# my-custom-nvim-config

![My terminal setup](assets/screenshot.png)

My macOS terminal setup: **kitty** + **tmux** + **Neovim (LazyVim)** + zsh, installable with one command.

## Forgot a command or shortcut?

Run this from anywhere in your terminal:

```sh
cmds
```

It prints my everyday commands and keybindings (shell, tmux splits, kitty, LazyVim, Claude Code)
with a short description each. Edit the list in `zsh/.local/bin/cmds`.

## Switching themes

```sh
theme               # show the current theme and the available ones
theme glass-grass   # translucent + blurred One Dark (default)
theme grass         # plain solid grey, VS Code "Dark Modern" (#1f1f1f)
```

kitty reloads immediately; restart Neovim to apply the theme there. Add your own by dropping a
kitty config in `kitty/.config/kitty/themes/` (and re-running `./install.sh --link-only`).

## What's inside

| Folder | Links to | Notes |
|---|---|---|
| `kitty/` | `~/.config/kitty/` | One Dark theme; launches straight into tmux |
| `tmux/` | `~/.tmux.conf` | Mouse, pbcopy selection, Alt+arrow panes, minimal UI |
| `nvim/` | `~/.config/nvim/` | LazyVim with custom plugins/dashboard |
| `zsh/` | `~/.zshrc`, `~/.zprofile`, `~/.local/bin/cmds`, `~/.local/bin/theme` | Minimal prompt, PATH, aliases, `cmds` cheat sheet, `theme` switcher |
| `git/` | `~/.gitconfig` | Identity kept out of the repo (`~/.gitconfig.local`) |
| `Brewfile` | | Every tool and font the setup needs |

## Built for agentic coding

This setup is designed around agentic coding with [Claude Code](https://claude.com/claude-code):
Claude runs in a terminal pane next to Neovim, and the `<leader>a` keymaps (toggle, focus, resume,
send selection, accept/deny diffs) connect the editor to it.

It isn't tied to Claude. Any terminal-based AI coding agent (Codex CLI, Gemini CLI, Aider, etc.)
works in the same tmux panes, and the editor integration lives in a single file,
`nvim/.config/nvim/lua/plugins/claudecode.lua`, so you can swap it for another agent's plugin
or remove it.

## Local model

`qwen` starts a local Qwen model with [Pi](https://www.npmjs.com/package/@earendil-works/pi-coding-agent)
and stops it when you quit. Pi asks no permission before running commands, so commit first.

`install.sh` installs `llama.cpp` but not Pi. Install it with
`npm install -g --prefix ~/.local @earendil-works/pi-coding-agent`, then add the model to
`~/.pi/agent/models.json` (not tracked here). The first run downloads about 24.5 GB.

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

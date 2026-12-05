# Dotfiles

macOS terminal setup: kitty + tmux + Neovim (LazyVim) + zsh. Installed via `./install.sh`.

## Layout

Each top-level folder is a package whose contents mirror `$HOME`. `install.sh` symlinks them into place, so editing `~/.tmux.conf` etc. edits this repo.

- `kitty/.config/kitty/` -> `~/.config/kitty/`
- `tmux/.tmux.conf` -> `~/.tmux.conf`
- `nvim/.config/nvim/` -> `~/.config/nvim/` (LazyVim; custom plugins in `lua/plugins/`)
- `zsh/` -> `~/.zshrc`, `~/.zprofile`, `~/.local/bin/cmds`
- `git/.gitconfig` -> `~/.gitconfig` (identity lives in untracked `~/.gitconfig.local`)
- `Brewfile`: all tools and fonts

## Conventions

- Keep files at their mirrored `$HOME` path inside the package folder; don't add files at the repo root without reason.
- Neovim config is Lua; follow `stylua.toml`.
- Keep machine-specific paths guarded so they no-op when the tool is absent.
- Never commit secrets or personal identity (use `*.local` files).
- When adding a new everyday command or keybinding, also add it to `zsh/.local/bin/cmds` (the `cmds` cheat sheet).
- Update `README.md` if the install flow or folder table changes.
- Don't commit or push unless asked.

## Status / TODO

<!-- Keep this short. Update when work starts, finishes, or priorities change. -->

- Current focus: (none yet)
- Open ideas: (none yet)

## Decisions & preferences

<!-- Things the user has said that should persist across sessions. -->

-

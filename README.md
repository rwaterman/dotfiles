# dotfiles

- [NeoVim](#neovim)
- [Node.js and Caveman](#nodejs-and-caveman)
- [Linux](#linux)

## NeoVim

`.config/nvim` is the default config (in this repo).

Profiles use `NVIM_APPNAME` — switch interactively with `nvims` (fzf), or launch directly:

| Command | Profile | Notes |
|---------|---------|-------|
| `nvim` / `v` | personal | Main config (this repo) |
| `nvim-lazyvim` | lazyvim | [LazyVim starter](https://github.com/LazyVim/starter) — clone separately |
| `nvim-nvchad` | nvchad | [NvChad starter](https://github.com/NvChad/starter) — clone separately |
| `nvim-kick` | kick | [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) — clone separately |

Community profiles are git submodules — they are cloned automatically with:

```sh
git clone --recurse-submodules <this-repo>
```

Update tracked submodules from upstream:

```sh
sync-submodules
```

## Node.js and Caveman

Interactive zsh uses nvm for Node.js on macOS and Linux. Run `nvm use` in a project with an `.nvmrc`. On macOS, `/opt/homebrew/bin/node` still selects Homebrew Node explicitly.

The stowed `~/bin/caveman` launcher uses the local nvm alias `caveman`. Before deploying these dotfiles, point it at the exact nvm version that already has the CLI. For example, on a machine running the CLI under `v26.15.1`:

```sh
nvm alias caveman v26.15.1
```

Until the alias is set, the launcher uses nvm's `default` version. Keep the alias pinned to an exact version so an nvm upgrade can be tested before it takes over. To update Caveman on the pinned runtime, run:

```sh
(nvm deactivate --silent && nvm use --silent caveman && npm install -g @caveman-ai/cli@latest && caveman update)
```

To move Caveman to a new Node.js version, install the CLI under that version and verify its binaries with `caveman update` before changing the alias. To run the CLI directly on the candidate version, use `"$NVM_BIN/caveman"`. Keep the previous runtime until `~/bin/caveman --version` works with the new alias.

## Linux

`bin/bootstrap-arch` and `bin/bootstrap-ubuntu` install the packages these dotfiles expect, then stow the repo into `$HOME`. Both can be run again safely and ask for `sudo` once.

```sh
git clone https://github.com/rwaterman/dotfiles.git ~/git/github/rwaterman/dotfiles
~/git/github/rwaterman/dotfiles/bin/bootstrap-arch
```

The Claude and Codex settings in this repo route through the caveman proxy, which is not installed on Linux. Keep `~/.claude/settings.json` and `~/.codex/config.toml` as plain local files there, and restow with:

```sh
stow --restow --ignore='\.claude/settings\.json' --ignore='\.codex/config\.toml' .
```

Linux uses Starship for the prompt unless oh-my-posh is installed.

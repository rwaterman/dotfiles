# dotfiles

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

## Local models (macOS)

Pi and OpenCode list two local servers. Start the one you need:

- Ajax 9B, port 8080: run `ajax`. It expects the weights and Python environment set up as below.
- Qwen, port 8000: open the oMLX app.

```sh
uvx --from huggingface_hub hf download pewdsiepie/Ajax-9B-MLX-8bit --revision 504dc6356e80725d213318776bbbff4071e483c1 --local-dir ~/models/Ajax-9B-MLX-8bit
uv venv --python 3.12 ~/models/ajax-venv
uv pip install --python ~/models/ajax-venv/bin/python mlx-vlm==0.8.6
```

## Linux

`bin/bootstrap-arch` and `bin/bootstrap-ubuntu` install the packages these dotfiles expect, then stow the repo into `$HOME`. Both can be run again safely and ask for `sudo` once.

```sh
git clone https://github.com/rwaterman/dotfiles.git ~/git/github/rwaterman/dotfiles
~/git/github/rwaterman/dotfiles/bin/bootstrap-arch
```

The Claude and Codex settings in this repo route through the caveman proxy, which is not installed on Linux. Keep `~/.claude/settings.json` and `~/.codex/config.toml` as plain local files there, and restow with:

```sh
stow --restow --ignore='\.claude/settings\.json' --ignore='\.codex/config\.toml' --ignore='\.config/opencode' --ignore='\.pi' .
```

The OpenCode and Pi configs are skipped there too, because their local models only run on macOS.

Linux uses Starship for the prompt unless oh-my-posh is installed.

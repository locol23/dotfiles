# Neovim startup

Neovim started from this repo's `nvim/` config uses Space as the leader key and shows line numbers.

## Sub-features

- `nvim-leader` sets the leader to a single space.
- `nvim-number` turns line numbers on.

## How to get to it (user POV)

- Run `nvim` or the `vi` alias so this config loads.
- Press Space in normal mode. That is the leader, used by mappings such as Space then `n` for the next buffer.
- Look at the gutter. Line numbers are visible.

## Driving it with control-dotfiles

Preconditions:

- `control-dotfiles doctor` printed `doctor ok` and a `nvim=` line that is not `nvim missing`.
- The disposable home's `~/.config/nvim` points at this repo's `nvim/` directory. Doctor checks that link.

- **Leader and numbers.** Start headless nvim so the config runs, then print the leader and the number option. Run `.cursor/skills/verify-dotfiles/scripts/control-dotfiles nvim`. The transcript contains `mapleader=[ ] number=true`.

## Gotchas

- The first headless start clones `lazy.nvim` into the disposable data directory and the plugin checker contacts the network. Wait until the process exits. A clone banner alone is not proof.
- If the lazy.nvim clone fails, `nvim/lua/config/lazy.lua` calls `vim.fn.getchar()`, which waits forever under `--headless`. Kill the nvim PID this command started. Do not kill every nvim on the machine.
- Do not point `XDG_DATA_HOME` at the account's `~/.local/share/nvim`. That shares plugin state with the user's editor.
- This journey does not open a buffer or press Space. The printed leader and `number` option are the proof.

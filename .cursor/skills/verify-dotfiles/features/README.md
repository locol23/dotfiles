# Dotfiles verification map

This directory is the maintained source for verifying the user-facing behavior of the locol23 dotfiles. Read the index before driving, then use the matching feature file as the recipe.

## Baseline preconditions

- Run `control-dotfiles launch` and require the `ready` line before any journey.
- The disposable home is `/tmp/dotfiles-verify-<run-id>/home`. The account home is not the instance.
- `HERDR_ENV=verify` is set by the harness. Do not unset it.
- `~/work/sample-repo` exists inside that home, on branch `main`, with untracked `README.md`.
- Run `control-dotfiles doctor` and require `doctor ok` plus `alias-g=git`.
- Never drive an instance that this run did not start.

## Driving conventions

- Start every recipe from the baseline state unless its preconditions say otherwise.
- Treat every command as literal. Keep quoted names and flags unchanged.
- Run shell actions through `control-dotfiles shell -- '<command>'`.
- Run tmux actions through `control-dotfiles tmux`.
- Run nvim actions through `control-dotfiles nvim`.
- Leave proof files in `~/Library/Logs/dotfiles-verify/<run-id>/`. Cleanup must not delete them.

## Proof and skip reporting

- Capture the user action and the resulting state, not only a final banner.
- Shell proof is the PTY transcript: the command text's output, including alias definitions and command results.
- Tmux proof includes the socket path, session name, prefix, and base index.
- Neovim proof includes the `mapleader` and `number` line from the headless run.
- Record the feature file and entry point used with every artifact.
- Report an unreachable path with the attempted command and the unmet precondition.
- Do not report a skipped entry point as verified through a different path.

## Feature entry contract

Each feature file starts with an H1 title and one paragraph describing the user-visible behavior. It then uses exactly four H2 sections in this order.

1. `Sub-features` lists short IDs with one line for each behavior.
2. `How to get to it (user POV)` lists every user entry point.
3. `Driving it with control-dotfiles` starts with `Preconditions:` and uses labeled bullets that pair each user action with an exact command and observable result.
4. `Gotchas` lists traps that can waste or invalidate a verification run.

## Features

- [Shell aliases](./shell-aliases.md) covers `g`, `l`, and `vi` in an interactive zsh after zinit loads.
- [Shell keys](./shell-keys.md) covers Ctrl-A, Ctrl-R, and Ctrl-E in that same shell.
- [Git aliases](./git-aliases.md) covers `g st` and `g b` in the seeded repository.
- [Tmux prefix](./tmux-prefix.md) covers the isolated tmux server's prefix and window index.
- [Neovim startup](./nvim-startup.md) covers headless startup, the space leader, and line numbers.

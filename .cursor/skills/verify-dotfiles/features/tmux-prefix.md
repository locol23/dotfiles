# Tmux prefix

Tmux started from this repo's `.tmux.conf` uses prefix Ctrl-T, and window numbers start at 1.

## Sub-features

- `tmux-prefix` sets the prefix to `C-t`.
- `tmux-base-index` numbers windows from 1.

## How to get to it (user POV)

- Start tmux with `~/.tmux.conf` loaded.
- Press Ctrl-T before a tmux command.
- Look at the window index in the status line. The first window is 1, not 0.

## Driving it with control-dotfiles

Preconditions:

- `control-dotfiles doctor` printed `doctor ok` and a `tmux=` line that is not `tmux missing`.
- No journey may use the default tmux socket.

- **Prefix and index.** Start the isolated server and read its global options. Run `.cursor/skills/verify-dotfiles/scripts/control-dotfiles tmux`. The transcript `tmux-prefix.txt` contains `socket=/tmp/dotfiles-verify-<run-id>/tmux.sock`, `session=verify`, `prefix C-t`, and `base-index 1`.

## Gotchas

- `tmux start-server` with no session exits immediately on tmux 3.8. The harness uses `new-session -d -s verify`.
- The status line runs `wifi` and `battery --tmux` every second. Missing helpers do not change `prefix` or `base-index`. Do not install them as part of the proof.
- Cleanup is the only thing that may stop this server, and only via this run's socket. `tmux kill-server` without `-S` kills the account server.
- Herdr, not tmux, is what `.zshrc` starts in a new terminal. This journey does not prove herdr. Herdr's prefix in `herdr/config.toml` is `ctrl+b`.

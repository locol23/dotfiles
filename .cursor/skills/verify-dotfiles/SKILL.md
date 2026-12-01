---
name: verify-dotfiles
description: Drive the locol23 dotfiles zsh shell, git aliases, isolated tmux, and headless nvim the way a user would, and capture proof. Use when changing this repo's shell, git, tmux, or nvim config and the change needs a disposable-home proof.
---

# Verify dotfiles

Prove user-facing behavior of this repo (`~/.dotfiles`) without running `install.sh` and without attaching to the account's herdr, Ghostty, or default tmux server. The harness is `control-dotfiles`. Read `features/README.md` before a journey, then follow that feature file.

Two runs can exist only as two scratch directories under `/tmp/dotfiles-verify-*`, each with its own tmux socket. Never point a run at `/Users/<account>` or at the default tmux socket.

## Launch

From the repo root:

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles launch
```

Launch builds a disposable home at `/tmp/dotfiles-verify-<run-id>/home`, symlinks this repo's `.zshrc`, `.zshenv`, `.zprofile`, `.p10k.zsh`, `.zsh/`, `.gitconfig`, `.gitignore_global`, and `nvim/` into it, copies `.gitconfig.local`, and seeds `~/work/sample-repo` with an untracked `README.md` on branch `main`. It then starts one interactive zsh in a PTY (`script -q -e`) with `HERDR_ENV=verify` so `.zshrc` does not `herdr && exit`. On a cold home, zinit clones into that home's `~/.local/share/zinit` before the shell is usable.

Ready is the line `ready run=<id> scratch=<path> evidence=<path>` after `evidence/launch-shell.txt` contains `g=git`. A process that has only printed the zinit banner is not ready.

`mise activate` still reads the macOS account's `~/.config/mise/config.toml` (passwd home, not this `HOME`). A `mise WARN ... is not trusted` line is expected. Do not run `mise trust`.

Do not launch by sourcing `~/.zshrc` in the account home, running `/usr/local/bin/dotfiles`, or running `install.sh`. Those edit Dock, displays, launchd, input sources, and Homebrew on the live machine.

## Doctor

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles doctor
```

Doctor is the first command whenever a run looks wrong. It must print `doctor ok` and `alias-g=git`, and the home path must stay under `/tmp/dotfiles-verify-*/home`. It checks that `.zshrc`, `.zsh`, and `nvim` symlinks resolve into this repo, and it records `zsh`, `nvim`, and `tmux` versions in the evidence directory. `nvim missing` or `tmux missing` fails only the journeys that need them.

## Drive

Prefer the feature file's command over an ad-hoc one. Shell journeys:

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles shell -- '<zsh -i -c body>'
```

The body runs after the real `.zshrc` (including zinit) inside the disposable home. Tmux:

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles tmux
```

This creates session `verify` on `/tmp/dotfiles-verify-<run-id>/tmux.sock` using this repo's `.tmux.conf`. It does not source that file into any other server. Neovim:

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles nvim
```

Headless nvim uses the disposable `XDG_*` directories and this repo's `nvim/` config. The first run clones lazy.nvim and contacts the network because `checker` is enabled.

Refuse these, even if a feature seems to need them:

- `scripts/organize-external-display.sh` and `displayplacer` (they move the live displays)
- `herdr`, `ide`, or any command that uses the account's herdr server
- `tmux source-file ~/.tmux.conf` without `-S` pointing at this run's socket
- `gbd` (deletes merged branches) and `dra` (stops every Docker container)
- `install.sh`

## Evidence

Proof goes to `~/Library/Logs/dotfiles-verify/<run-id>/`. Keep the transcript of the command and the resulting state. Shell proof is the PTY typescript. Tmux proof is `tmux-prefix.txt` (socket path, session name, `prefix`, `base-index`). Neovim proof is `nvim-startup.txt`.

A passing journey shows the user action and the end state in that transcript. For `g` / `l` / `vi`, the alias lines and the `ls` / `git status` output are both required. `g status --short` and a following `git status --short` must agree. Do not treat `mise WARN` as success or failure.

Redact `github_pat_` and `gh*_` tokens if `.zshenv` printed them. Do not dump the environment.

Mocks are not used. `HERDR_ENV=verify` is the same guard `.zshrc` uses when a shell is already inside herdr; it is how this harness stays off the shared server. The skipped herdr attach is unverified.

## Cleanup

```bash
.cursor/skills/verify-dotfiles/scripts/control-dotfiles cleanup
```

Cleanup kills tmux only when this run's socket has session `verify`, deletes `/tmp/dotfiles-verify-<run-id>/`, and leaves `~/Library/Logs/dotfiles-verify/<run-id>/` in place. It never uses `killall` or `pkill`. After a failed launch or drive, run cleanup before launching again.

## Helpers

`scripts/control-dotfiles` is the only helper. Invoke it by path, as shown above. `launch` prints the ready line. `doctor` prints `doctor ok`. `shell`, `tmux`, and `nvim` print `transcript=<evidence file>` or the tmux report. `cleanup` prints `evidence kept at <dir>`.

# Shell aliases

Interactive zsh from this repo exposes `g` as git, `l` as `ls -la`, and `vi` as nvim. After the shell finishes starting, those names run the underlying commands.

## Sub-features

- `alias-g` defines `g` as `git`.
- `alias-l` defines `l` as `ls -la` and lists the working directory.
- `alias-vi` defines `vi` as `nvim`.

## How to get to it (user POV)

- Open a shell that has already passed the herdr handoff, so `.zshrc` continues instead of executing `herdr`.
- Type `g`, `l`, or `vi` at the prompt.

## Driving it with control-dotfiles

Preconditions:

- `control-dotfiles doctor` printed `doctor ok` and `alias-g=git`.
- The seeded repo is `~/work/sample-repo` inside the disposable home, with untracked `README.md`.

- **Alias definitions and directory listing.** In that repo, print the three aliases, list the directory, and ask git for a short status through `g` and again through `git`. Run `.cursor/skills/verify-dotfiles/scripts/control-dotfiles shell -- 'cd ~/work/sample-repo && alias g && alias l && alias vi && l && g status --short && git status --short'`. The transcript contains `g=git`, `l='ls -la'`, `vi=nvim`, a directory line naming `README.md`, and two identical status lines `?? README.md`.

## Gotchas

- A shell with `HERDR_ENV` and `TMUX` unset executes `herdr && exit` and attaches to the account server. The harness sets `HERDR_ENV=verify`. Do not unset it.
- The first launch clones zinit. `g=git` before that clone finishes is not proof.
- `mise WARN ... is not trusted` refers to the account mise config. Do not run `mise trust`.
- `l` is `ls -la`. A transcript that only shows `alias` output does not prove the alias runs.
- `g status --short` and `git status --short` must match. If only the alias form is present, the journey is incomplete.

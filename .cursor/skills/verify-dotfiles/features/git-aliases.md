# Git aliases

Git, configured by this repo's `.gitconfig`, treats `st` as `status` and `b` as `branch`. In the shell those are typed as `g st` and `g b`. `branch` uses `cat` as its pager, so the branch list returns to the prompt.

## Sub-features

- `git-st` shows the seeded repo's short status through `g st`.
- `git-b` lists branches through `g b` and returns without a pager.

## How to get to it (user POV)

- From a repository, type `g st`.
- From a repository, type `g b`.

## Driving it with control-dotfiles

Preconditions:

- `control-dotfiles doctor` printed `doctor ok`.
- `~/work/sample-repo` is on `main` with untracked `README.md`.

- **Status and branches.** In the seeded repo, run short status and list branches. Run `.cursor/skills/verify-dotfiles/scripts/control-dotfiles shell -- 'cd ~/work/sample-repo && g st --short && g b'`. The transcript contains `?? README.md` and a branch line `* main`. The command exits 0 without waiting on a pager.

## Gotchas

- `g st` is `git status`. `--short` is required for the stable `?? README.md` line.
- `g b` is `git branch`. The repo sets `pager.branch=cat`. If the transcript blocks with no exit, the pager is not `cat` and the journey fails.
- `g pf` is `push --force-with-lease`. Do not run it in a proof.
- The seeded repo has no commits. `g b` still prints `* main` because `git init -b main` created that branch. A missing `main` line means the seed did not run.

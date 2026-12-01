# Shell keys

Interactive zsh binds Ctrl-A to the start of the line, Ctrl-E to the line editor, and Ctrl-R to the fzf history widget once fzf's key bindings have loaded.

## Sub-features

- `key-ctrl-a` moves to the beginning of the line.
- `key-ctrl-e` opens the command-line editor.
- `key-ctrl-r` opens fzf history search.

## How to get to it (user POV)

- Open a shell that has finished `.zshrc`, including the fzf block in `.zsh/function.zsh`.
- Press Ctrl-A, Ctrl-E, or Ctrl-R at the prompt.

## Driving it with control-dotfiles

Preconditions:

- `control-dotfiles doctor` printed `doctor ok`.
- fzf's shell bindings exist at `/opt/homebrew/opt/fzf/shell/key-bindings.zsh`. If that file is absent, stop and record the missing path. Do not assert a different widget.

- **Widget names.** Ask zsh which widgets those keys run. Run `.cursor/skills/verify-dotfiles/scripts/control-dotfiles shell -- 'bindkey "^A"; bindkey "^R"; bindkey "^e"'`. The transcript contains `"^A" beginning-of-line`, `"^R" fzf-history-widget`, and `"^e" edit-command-line`.

## Gotchas

- `.zshrc` first binds Ctrl-R to `history-incremental-search-backward`. `.zsh/function.zsh` then sources fzf and replaces it. Proof is `fzf-history-widget`. A transcript that shows only the earlier widget means fzf did not load.
- `zsh -i -c` without a PTY prints `can't change option: zle` and still reports `bindkey`. The harness uses `script`, so that line should be absent. If it appears, the journey did not get a terminal.
- These commands print widget names. They do not press the keys inside the line editor.

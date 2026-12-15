# AGENTS.md

Instructions for AI coding agents working in or with this repository.

## What this repo is

A single shell file, `gh.sh`, that defines `gh*` aliases and six small functions around the
GitHub CLI (`gh`). There is no build, no tests, and no dependencies. See `README.md` for what
each shortcut does.

## Task: install `gh.sh` into the user's `~/.zshrc`

When a user asks you to install, set up, or enable the GitHub CLI aliases, follow this
procedure. **Do not download, write, or edit anything until the user has confirmed the plan in
step 2.**

### 1. Decide the install path

- **Default:** `/Users/Shared/LDE/cli-aliases/gh.sh`
- Use the default unless the user names a different location.
- The default directory may not exist yet. Plan to create it with `mkdir -p`.

### 2. Ask and confirm before doing anything

Present the plan to the user in one short message and wait for an explicit yes. The plan must
state:

1. The source: `https://raw.githubusercontent.com/carlosmarte/LDE-cli-alias-gh/main/gh.sh`
   (or the local checkout path if the repo is already cloned on this machine).
2. The destination file (the default path above, or the user's override).
3. That `~/.zshrc` will be appended with a `source` line guarded by a file-exists check, unless
   it already loads the destination (see step 4).
4. Whether the destination file already exists and will be overwritten.
5. Whether `~/.zshrc` already contains a `gh.sh` source line or a loop that sources every
   file in the destination directory (if so, you will not add a duplicate).
6. Whether any other sourced file defines the same names. Check with
   `grep -nE 'alias gh[a-z]*=|^gh[a-z]*\(\)' ~/.zshrc "$(dirname "$DEST")"/*.sh`. Whichever file
   is sourced last wins, so name each overlap and say which definition will take effect.
7. Whether an installed command shares a shortcut's name. Check with
   `command -v ghi ghb ghcl ghst ghcp ghsync`. The aliases shadow those commands in interactive
   shells, so say so if any is present.

Offer the user the chance to change the destination path. If the user declines or does not
answer, stop. Do not proceed on an assumed yes.

### 3. Pull the file

Only after confirmation:

```sh
mkdir -p "$(dirname "$DEST")"
curl -fsSL https://raw.githubusercontent.com/carlosmarte/LDE-cli-alias-gh/main/gh.sh -o "$DEST"
```

If the repo is already cloned locally, copying `gh.sh` from the checkout is acceptable instead
of `curl`. If `curl` fails, report the error and stop. Do not fall back to writing the aliases
from memory.

Sanity-check the download before installing it: the file should be plain text containing only
comments, the `GH_BIN` assignment, `alias gh...` lines, one `unalias` line, and the functions
`ghpf`, `ghrff`, `ghcifail`, `ghpctx`, `ghmine` and `ghget`. If it contains anything else, stop
and show it to the user.

### 4. Wire it into `~/.zshrc`

First check for an existing line:

```sh
grep -nE 'gh\.sh|cli-aliases' ~/.zshrc
```

If a line already sources the chosen destination, or a loop sources every `*.sh` file in its
directory, skip this step. If a line sources `gh.sh` from a different path, tell the user and
ask whether to replace it. Otherwise append:

```sh
cat >> ~/.zshrc <<'ZSH'

# LDE-cli-alias-gh aliases
[ -f /Users/Shared/LDE/cli-aliases/gh.sh ] && source /Users/Shared/LDE/cli-aliases/gh.sh
ZSH
```

Substitute the real destination if the user chose a different path. Append only. Do not rewrite
or reorder other content in `~/.zshrc`, and do not touch `~/.zprofile`, `~/.bashrc`, or any other
shell file unless the user asks.

### 5. Check the prerequisites

```sh
command -v gh || ls -l /opt/homebrew/bin/gh
gh auth status
command -v fzf jq
```

- If the GitHub CLI is not installed, say so. The aliases are harmless but will not run.
- If `gh auth status` reports no logged-in account, tell the user to run `gh auth login`. Do not
  run it for them; it is interactive.
- If `fzf` is missing, tell the user that `ghpf` will print the PR list and `ghrff` will use the
  most recent failed run instead of opening a picker.
- If `jq` is missing, tell the user that `ghget` will print the raw response.
- Do not install `fzf` or `jq` unless the user asks.

### 6. Verify

Load the file in a clean zsh so the user's current shell and other alias files are not involved:

```sh
zsh -fc 'source "$1" && alias | grep -cE "^gh" && whence -w ghpf ghrff ghcifail ghpctx ghmine ghget' _ "$DEST"
```

Expect `60`, followed by six lines ending in `function`. Then tell the user to run
`source ~/.zshrc` or open a new terminal, and show them `ghp` and `ghrl` as the two shortcuts to
try first.

Do not run a shortcut that changes state on GitHub to verify the install: `ghpc`, `ghpcd`,
`ghprdy`, `ghpm`, `ghpma`, `ghprb`, `ghpap`, `ghprc`, `ghprq`, `ghic`, `ghicl`, `ghid`, `ghrr`,
`ghwr`, `ghski`, `ghat create`, `ghfork`, `ghsync`, `ghgist` or `ghaus`. Those open, merge or
review pull requests, change issues, start workflow runs, create repos or gists, or switch the
active account.

### Summary of guard rails

- Default destination: `/Users/Shared/LDE/cli-aliases/gh.sh`.
- Always ask and confirm before pulling the file and before editing `~/.zshrc`.
- Never overwrite an existing destination file or `~/.zshrc` line without saying so first.
- Append to `~/.zshrc`; never rewrite it.
- Never delete or edit another alias file to resolve a name overlap without the user's say-so.

## Task: update an existing install

Re-run step 3 to the same destination (confirm first, since it overwrites), then step 6.
`~/.zshrc` does not need to change.

## Task: uninstall

Confirm first, then remove the `source` block from `~/.zshrc` (if step 4 added one) and delete
the destination file.

## Using the shortcuts as an agent

Shell aliases are not loaded in the non-interactive shells agents run commands in. If a user
asks you to run one, run the underlying `gh` command from the README table instead. Do not run a
merge, review, close, rerun or other state-changing command unless the user asked for the
shortcut that performs it.

## Editing `gh.sh`

- Keep the naming matrix: `gh` prefix, then the domain (`p`, `i`, `r`, `w`, `b`, ...), then the
  action.
- Never define an alias or function named `gh`. It would shadow the binary.
- Keep each alias on one line, single-quoted, with a trailing `#` comment. Single quotes make
  `$GH_BIN` expand when the alias runs, which keeps paths with spaces intact.
- Use a function only when an alias cannot do the job, and add its name to the `unalias` line.
- Prefer `--json` with `--jq` or `--template` over parsing human-readable output.
- The file must keep working in both zsh and bash.
- Check every subcommand and flag against `gh <command> --help` before adding it.
- Keep the README tables and the expected alias count in step 6 in sync with the file.

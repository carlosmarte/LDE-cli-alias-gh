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
3. That the shared loader block (step 4) will be appended to `~/.zshrc`, unless it is already
   there. It sources every `*.sh` file in the directory, not only `gh.sh`, so list any other
   `*.sh` files already present.
4. Whether the destination file already exists and will be overwritten.
5. Whether `~/.zshrc` already contains the loader (if so, you will not add a duplicate), or an
   older line that sources only `gh.sh` (if so, ask whether to remove it).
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

All `LDE-cli-alias-*` repos share one loader block, which sources every `*.sh` file in
`/Users/Shared/LDE/cli-aliases/`. First check what is already there:

```sh
grep -nE 'gh\.sh|cli-aliases' ~/.zshrc
```

- **The loader, or another loop over that directory, is present:** do not add it again.
- **A line sources only `gh.sh`:** with the loader, the file would load twice. Ask the user
  whether to remove that line, and remove nothing else.
- **No loader:** append it:

```sh
grep -qF '>>> LDE cli-aliases loader >>>' ~/.zshrc || cat >> ~/.zshrc <<'ZSH'

# >>> LDE cli-aliases loader >>>
# Sources every LDE-cli-alias-* file; (N) = no error when the folder is empty or missing
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh(N); do
  source "$_lde_alias_file"
done
unset _lde_alias_file
# <<< LDE cli-aliases loader <<<
ZSH
```

**Warnings. Tell the user about any that apply:**

- **Add it once.** Never add a second loader or a per-repo `source` line for this directory.
- **Every `*.sh` file in the directory runs in every new terminal.** Name any file there that you
  did not install, and do not make the directory writable by other users.
- **Name clashes: the last file wins.** Files load in alphabetical order.
- **Keep the files fast.** Commands that run while a file loads slow down every new terminal.
- **zsh only.** `(N)` is a syntax error in bash. For `~/.bashrc`, use the bash version in
  `README.md`.

If the user chose a destination outside that directory, the loader will not find it. Append a
guarded line for that file instead: `[ -f "/their/path/gh.sh" ] && source "/their/path/gh.sh"`.

Append only, apart from an older line the user agreed to remove. Do not rewrite or reorder other
content in `~/.zshrc`, and do not touch `~/.zprofile`, `~/.bashrc`, or any other shell file unless
the user asks.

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
- Append to `~/.zshrc`; never rewrite it. Add the shared loader at most once.
- Never remove the shared loader when uninstalling a single alias file.
- Never delete or edit another alias file to resolve a name overlap without the user's say-so.

## Task: update an existing install

Re-run step 3 to the same destination (confirm first, since it overwrites), then step 6.
`~/.zshrc` does not need to change.

## Task: uninstall

Confirm first, then delete the destination file. Leave the loader in `~/.zshrc`, because other
`LDE-cli-alias-*` files use it. Remove only a line that sources `gh.sh` by name, if there is one.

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

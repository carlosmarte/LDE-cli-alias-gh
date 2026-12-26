# LDE-cli-alias-gh

Shell aliases around the GitHub CLI (`gh`) so the daily pull request, issue and Actions commands
are a few keystrokes: create and merge PRs, watch checks, triage issues, dump failed CI logs, and
reach the agent, auth and governance subcommands. Everything lives in a single file,
[`gh.sh`](gh.sh), and works in zsh and bash.

This is the `gh` counterpart of
[LDE-cli-alias-claude](https://github.com/carlosmarte/LDE-cli-alias-claude) and
[LDE-cli-alias-antigravity](https://github.com/carlosmarte/LDE-cli-alias-antigravity) and follows
the same layout.

## Naming matrix

Shortcuts start with `gh`, then a domain prefix, then an action. Nothing redefines `gh` itself,
so scripts, CI and `gh <subcommand>` keep working.

| Prefix | Domain |
|---|---|
| `ghp*` | Pull requests |
| `ghi*` | Issues |
| `ghr*` | Actions runs |
| `ghw*`, `ghcache` | Workflows and caches |
| `ghb*` | Browser (`gh browse`) |
| `ghrepo*`, `ghcl`, `ghfork`, `ghsync`, `ghrel*`, `ghgist` | Repo, releases and gists |
| `ghsk*`, `ghat*`, `ghcp` | Skills, agent tasks and Copilot |
| `ghau*`, `ghrules`, `ghattest`, `ghsec`, `ghvar` | Auth, governance and secrets |

Common action suffixes: `l` list, `v` view, `w` `--web` (or watch), `c` create.

## Quick reference

| Shortcut | Domain | What it does |
|---|---|---|
| `ghp` / `ghpl` / `ghpf` | Pull requests | Status / list / `fzf` picker that checks out the selected PR |
| `ghpc` / `ghpcd` | Pull requests | `pr create --fill-first`, ready or `--draft` |
| `ghpckw` | CI checks | `pr checks --watch --fail-fast` |
| `ghpm` / `ghpma` / `ghprb` | Merge | Squash now / squash when requirements pass / rebase, all deleting the branch |
| `ghpap` / `ghprc "text"` / `ghprq "text"` | Review | Approve / comment / request changes |
| `ghi` / `ghim` / `ghid <issue>` | Issues | Status / assigned to you / linked branch, checked out |
| `ghrl` / `ghrw` / `ghrr` | Actions | List 15 runs / watch with exit status / rerun failed jobs |
| `ghrf <id>` / `ghrff` | CI debugging | Failed-step logs by id, or from an `fzf` picker of failed runs |
| `ghcifail` | Agent piping | Failed-step logs of the latest failed run on the current branch |
| `ghpctx [pr]` | Agent context | One JSON bundle: PR metadata, files, reviews, comments, checks |
| `ghmine` | Triage | Review requests, your open PRs and assigned issues across GitHub |
| `ghsk` / `ghat` / `ghcp` | Agents | `gh skill` / `gh agent-task` / `gh copilot` |
| `ghau` / `ghaus` | Auth | Show the active account / switch accounts |
| `ghrules` / `ghattest` | Governance | List rulesets / verify an artifact attestation |

`ghpm`, `ghpma`, `ghprb`, `ghpap`, `ghprq`, `ghicl`, `ghrr`, `ghwr`, `ghfork`, `ghsync` and
`ghgist` change state on GitHub. The rest only read.

### Piping into an AI CLI

`ghcifail`, `ghrf`, `ghrff` and `ghpctx` write plain text or JSON to stdout, so they pipe straight
into a headless agent query such as `clq` (LDE-cli-alias-claude) or `agq`
(LDE-cli-alias-antigravity):

```sh
ghcifail | clq "Identify the root cause and the minimal fix"
ghpctx 123 | clq "Summarize the open review feedback"
ghpctx --jq '.files[].path'
```

## Aliases

`gh` below stands for `$GH_BIN`.

### Pull requests

| Alias | Runs | What it does |
|---|---|---|
| `ghp` | `gh pr status` | PRs relevant to you in this repo. |
| `ghpl` | `gh pr list` | Lists open PRs. |
| `ghpv` | `gh pr view` | Views the current branch's PR, or the one you name. |
| `ghpvw` | `gh pr view --web` | Opens the PR in the browser. |
| `ghpd` | `gh pr diff` | Shows the PR diff. |
| `ghpc` | `gh pr create --fill-first` | Creates a PR using the first commit for title and body. |
| `ghpcd` | `gh pr create --draft --fill-first` | The same, as a draft. |
| `ghpco` | `gh pr checkout` | Checks out a PR by number, URL or branch. |
| `ghpck` | `gh pr checks` | Shows CI status for the PR. |
| `ghpckw` | `gh pr checks --watch --fail-fast` | Watches CI and exits on the first failure. |
| `ghprdy` | `gh pr ready` | Marks a draft PR ready for review. |
| `ghpm` | `gh pr merge --squash --delete-branch` | Squash merges now and deletes the branch. |
| `ghpma` | `gh pr merge --auto --squash --delete-branch` | Squash merges once requirements pass. |
| `ghprb` | `gh pr merge --rebase --delete-branch` | Rebase merges now and deletes the branch. |
| `ghpap` | `gh pr review --approve` | Approves the PR. |
| `ghprc` | `gh pr review --comment -b` | Leaves a comment review. The body is required. |
| `ghprq` | `gh pr review --request-changes -b` | Requests changes. The body is required. |

### Issues

| Alias | Runs | What it does |
|---|---|---|
| `ghi` | `gh issue status` | Issues relevant to you in this repo. |
| `ghil` | `gh issue list` | Lists open issues. |
| `ghim` | `gh issue list --assignee @me` | Lists open issues assigned to you. |
| `ghiv` | `gh issue view` | Views an issue. |
| `ghivw` | `gh issue view --web` | Opens an issue in the browser. |
| `ghic` | `gh issue create` | Creates an issue. |
| `ghicl` | `gh issue close` | Closes an issue. |
| `ghid` | `gh issue develop --checkout` | Creates a branch linked to the issue and checks it out. |

### Actions

| Alias | Runs | What it does |
|---|---|---|
| `ghrl` | `gh run list --limit 15` | Lists the 15 most recent runs. |
| `ghrv` | `gh run view` | Views a run. Prompts for one when no id is given. |
| `ghrvw` | `gh run view --web` | Opens a run in the browser. |
| `ghrw` | `gh run watch --exit-status` | Watches a run and exits non-zero if it fails. |
| `ghrf` | `gh run view --log-failed` | Prints the logs of the failed steps only. |
| `ghrr` | `gh run rerun --failed` | Reruns only the failed jobs. |
| `ghwl` | `gh workflow list` | Lists workflows. |
| `ghwr` | `gh workflow run` | Triggers a `workflow_dispatch` run. |
| `ghcache` | `gh cache list` | Lists Actions caches. |

### Skills, agent tasks and Copilot

These wrap `gh` commands that are in preview and may change.

| Alias | Runs | What it does |
|---|---|---|
| `ghsk` | `gh skill` | Agent skills: `ghsk search`, `preview`, `update`, `publish`. |
| `ghskl` | `gh skill list` | Lists installed skills. |
| `ghski` | `gh skill install` | Installs a skill from a repo. |
| `ghat` | `gh agent-task` | Remote agent tasks: `ghat create`. |
| `ghatl` | `gh agent-task list` | Lists agent tasks. |
| `ghatv` | `gh agent-task view` | Views an agent task session. |
| `ghcp` | `gh copilot` | Runs the GitHub Copilot CLI. |

### Repo, browser, releases and gists

| Alias | Runs | What it does |
|---|---|---|
| `ghst` | `gh status` | Issues, PRs and notifications across your repos. |
| `ghb` | `gh browse` | Opens the repo, a file or an issue number in the browser. |
| `ghbp` | `gh browse --projects` | Opens the repo's projects. |
| `ghbs` | `gh browse --settings` | Opens the repo's settings. |
| `ghbw` | `gh browse --wiki` | Opens the repo's wiki. |
| `ghrepov` | `gh repo view` | Shows the repo description and README. |
| `ghrepow` | `gh repo view --web` | Opens the repo in the browser. |
| `ghcl` | `gh repo clone` | Clones a repo: `ghcl OWNER/REPO`. |
| `ghfork` | `gh repo fork --clone=false` | Forks without cloning. |
| `ghsync` | `gh repo sync` | Syncs the local branch, or a fork, with its upstream. |
| `ghrel` | `gh release list` | Lists releases. |
| `ghrelv` | `gh release view` | Views the latest release, or the tag you name. |
| `ghgist` | `gh gist create` | Creates a secret gist. Add `-p` for a public one. |

### Auth, governance and secrets

| Alias | Runs | What it does |
|---|---|---|
| `ghau` | `gh auth status` | Shows the active account and token scopes. |
| `ghaus` | `gh auth switch` | Switches the active GitHub account. |
| `ghrules` | `gh ruleset list` | Lists the repo's rulesets. |
| `ghattest` | `gh attestation verify` | Verifies an artifact's provenance. |
| `ghsec` | `gh secret list` | Lists secret names. Values are never shown. |
| `ghvar` | `gh variable list` | Lists Actions variables. |

## Functions

| Function | What it does |
|---|---|
| `ghpf` | Pipes the 50 most recent open PRs into `fzf` and checks out the selected one. Without `fzf` it prints the PR list. |
| `ghrff` | Pipes the 20 most recent failed runs into `fzf` and prints the selected run's failed-step logs. Without `fzf` it uses the most recent failed run. |
| `ghcifail` | Prints the failed-step logs of the latest failed run on the current git branch. Returns 1 when there is none. |
| `ghpctx [pr]` | Prints one JSON object with the PR's number, title, state, branches, body, files, reviews, comments and check results. |
| `ghmine` | Searches all of GitHub for PRs awaiting your review, your open PRs, and issues assigned to you. |
| `ghget <path>` | Authenticated, paginated REST `GET`, pretty-printed with `jq` when it is installed. |

`ghpctx` passes its arguments to `gh pr view`, so `ghpctx 123 --jq .title` works. With no
argument it uses the current branch's PR.

`ghget` passes its arguments to `gh api --paginate`. A multi-page response is printed as one JSON
document per page.

`ghpf` and `ghrff` take the first column of the selected line as the PR number or run id.

## Optional: native `gh alias` entries

Shell aliases are not available where `gh` is invoked directly, such as Makefiles and
non-interactive scripts. For those, `gh` has its own alias store in `~/.config/gh/config.yml`.
Run once if you want the short forms inside `gh` too (`gh co` for `pr checkout` ships built in):

```sh
gh alias set pv 'pr view'
gh alias set pc 'pr create --fill-first'
gh alias set pcd 'pr create --draft --fill-first'
gh alias set pck 'pr checks --watch --fail-fast'
gh alias set pm 'pr merge --squash --delete-branch'
gh alias set rl 'run list --limit 15'
gh alias set rf 'run view --log-failed'
gh alias set whoami 'auth status'
```

## Differences from `gh` defaults

- **Gists are secret.** `gh gist create` has no `--private` flag; a gist is secret unless you pass
  `--public`. `ghgist` relies on that default.
- **Merges delete the branch.** `ghpm`, `ghpma` and `ghprb` always pass `--delete-branch`. Run
  `gh pr merge` directly to keep it.
- **`ghfork` does not clone.** It passes `--clone=false`, so it never prompts.

## Configuration

Set the variable before the file is sourced to override it.

| Variable | Default | Purpose |
|---|---|---|
| `GH_BIN` | `gh` from `PATH`; `/opt/homebrew/bin/gh` if `gh` is not on `PATH` but exists there | The GitHub CLI executable. |

Paths containing spaces are supported.

## Requirements

- [GitHub CLI](https://cli.github.com) (`gh`), authenticated with `gh auth login`. The skill,
  agent-task and Copilot shortcuts need a recent release; checked against `gh` 2.103.
- Optional: [`fzf`](https://github.com/junegunn/fzf) for the `ghpf` and `ghrff` pickers.
- Optional: [`jq`](https://jqlang.org) for pretty-printing in `ghget`.

## Install

The aliases are sourced from `~/.zshrc`. The recommended location for the file is
`/Users/Shared/LDE/cli-aliases/gh.sh` so it is shared across users on the machine.
The loader below reads only that folder; to keep the file elsewhere, source it directly.

```sh
mkdir -p /Users/Shared/LDE/cli-aliases
curl -fsSL https://raw.githubusercontent.com/carlosmarte/LDE-cli-alias-gh/main/gh.sh \
  -o /Users/Shared/LDE/cli-aliases/gh.sh

# add the shared loader to ~/.zshrc, unless it is already there
grep -qF '>>> LDE cli-aliases loader >>>' ~/.zshrc || cat >> ~/.zshrc <<'ZSH'

# >>> LDE cli-aliases loader >>>
# Sources every LDE-cli-alias-* file; (N) = no error when the folder is empty or missing
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh(N); do
  source "$_lde_alias_file"
done
unset _lde_alias_file
# <<< LDE cli-aliases loader <<<
ZSH

source ~/.zshrc
```

Or, if you have this repo cloned, source it straight from the checkout:

```sh
echo 'source /path/to/LDE-cli-alias-gh/gh.sh' >> ~/.zshrc
```

### The `~/.zshrc` loader

One loader block in `~/.zshrc` serves every `LDE-cli-alias-*` repo. It sources each `*.sh` file in
`/Users/Shared/LDE/cli-aliases/`, so adding another alias file needs no further `~/.zshrc` edit:

```zsh
# >>> LDE cli-aliases loader >>>
# Sources every LDE-cli-alias-* file; (N) = no error when the folder is empty or missing
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh(N); do
  source "$_lde_alias_file"
done
unset _lde_alias_file
# <<< LDE cli-aliases loader <<<
```

> [!WARNING]
> - **Add it once.** The block is shared by all `LDE-cli-alias-*` repos. Do not add one per repo.
> - **Remove older single-file lines.** If `~/.zshrc` still has a line such as
>   `[ -f /Users/Shared/LDE/cli-aliases/gh.sh ] && source ...`, delete it, or the file loads twice.
> - **Every `*.sh` file in the folder runs in every new terminal.** Keep only files you trust there,
>   and do not make the folder writable by other users. Other file types are ignored.
> - **Name clashes: the last file wins.** Files load in alphabetical order, so if two define the
>   same name, the later filename takes effect.
> - **Keep the files fast.** A command that runs while a file loads, such as `$(brew --prefix)` or
>   `eval "$(tool init)"`, slows down every new terminal. Put it inside a function instead.
> - **zsh only.** `(N)` is a syntax error in bash. In `~/.bashrc`, use the version below.

```bash
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh; do
  if [ -f "$_lde_alias_file" ]; then source "$_lde_alias_file"; fi
done
unset _lde_alias_file
```

### Installing with an AI agent

[`AGENTS.md`](AGENTS.md) contains step-by-step instructions for a coding agent (Claude Code,
Codex, Cursor, etc.) to install `gh.sh` into your `~/.zshrc`. The agent defaults to the shared
path above and asks for confirmation before downloading or editing anything.

## Update

Re-run the `curl` command above to overwrite the file with the latest version, then
`source ~/.zshrc` or open a new shell.

## Uninstall

Delete the file. Leave the loader in `~/.zshrc`, because other `LDE-cli-alias-*` files use it:

```sh
rm /Users/Shared/LDE/cli-aliases/gh.sh
```

## Verify

```sh
alias | grep -E '^gh'
ghau               # shows the active account
alias ghpm         # shows the merge flags
ghrl
```

## License

[MIT](LICENSE)

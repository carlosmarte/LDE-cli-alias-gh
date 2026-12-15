# GitHub CLI (gh) shell shortcuts (zsh / bash). Source this file from ~/.zshrc or ~/.bashrc.

# ------------------------------------------------------------------------------
# GitHub CLI — Base Variables (export GH_BIN before sourcing to override)
# ------------------------------------------------------------------------------
if [ -z "${GH_BIN:-}" ]; then
  if ! command -v gh >/dev/null 2>&1 && [ -x /opt/homebrew/bin/gh ]; then
    GH_BIN="/opt/homebrew/bin/gh"   # Homebrew install that is not on PATH yet
  else
    GH_BIN="gh"   # whatever is on PATH
  fi
fi

# Aliases below are single-quoted so the variable expands when the alias runs.
# That keeps argument boundaries intact, including paths that contain spaces.
# Nothing here redefines `gh` itself, so scripts, CI and `gh <subcommand>` keep working.

# ------------------------------------------------------------------------------
# Naming Matrix (prefix = domain, suffix = action)
#   ghp*   = Pull requests          ghi*   = Issues
#   ghr*   = Actions runs           ghw*   = Workflows (ghcache = caches)
#   ghb*   = Browser                ghrepo* / ghrel* = Repo / releases
#   ghsk* / ghat* / ghcp = Skills / agent tasks / Copilot
#   ghau*  = Auth                   ghrules / ghattest / ghsec / ghvar = Governance
#   Common suffixes: l = list, v = view, w = --web (or watch), c = create
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Pull Requests (Daily Driver Lifecycle)
# ------------------------------------------------------------------------------
alias ghp='"$GH_BIN" pr status'   # PRs relevant to you in this repo
alias ghpl='"$GH_BIN" pr list'   # list open PRs
alias ghpv='"$GH_BIN" pr view'   # view the current branch's PR (or pass a number)
alias ghpvw='"$GH_BIN" pr view --web'   # open the PR in the browser
alias ghpd='"$GH_BIN" pr diff'   # show the PR diff
alias ghpc='"$GH_BIN" pr create --fill-first'   # create a PR from the first commit's title/body
alias ghpcd='"$GH_BIN" pr create --draft --fill-first'   # the same, as a draft
alias ghpco='"$GH_BIN" pr checkout'   # check out a PR by number, URL or branch
alias ghpck='"$GH_BIN" pr checks'   # CI status for the PR
alias ghpckw='"$GH_BIN" pr checks --watch --fail-fast'   # watch CI, exit on the first failure
alias ghprdy='"$GH_BIN" pr ready'   # mark a draft PR ready for review

# Merge Shortcuts (delete the branch after merging)
alias ghpm='"$GH_BIN" pr merge --squash --delete-branch'   # squash merge now
alias ghpma='"$GH_BIN" pr merge --auto --squash --delete-branch'   # squash merge once requirements pass
alias ghprb='"$GH_BIN" pr merge --rebase --delete-branch'   # rebase merge now

# Quick Review Verdicts
alias ghpap='"$GH_BIN" pr review --approve'   # approve the PR
alias ghprc='"$GH_BIN" pr review --comment -b'   # comment review: ghprc "text"
alias ghprq='"$GH_BIN" pr review --request-changes -b'   # request changes: ghprq "text"

# ------------------------------------------------------------------------------
# Issues & Triage
# ------------------------------------------------------------------------------
alias ghi='"$GH_BIN" issue status'   # issues relevant to you in this repo
alias ghil='"$GH_BIN" issue list'   # list open issues
alias ghim='"$GH_BIN" issue list --assignee @me'   # open issues assigned to you
alias ghiv='"$GH_BIN" issue view'   # view an issue
alias ghivw='"$GH_BIN" issue view --web'   # open an issue in the browser
alias ghic='"$GH_BIN" issue create'   # create an issue
alias ghicl='"$GH_BIN" issue close'   # close an issue
alias ghid='"$GH_BIN" issue develop --checkout'   # create a linked branch and check it out

# ------------------------------------------------------------------------------
# GitHub Actions (Runs, Workflows, Caches)
# ------------------------------------------------------------------------------
alias ghrl='"$GH_BIN" run list --limit 15'   # the 15 most recent runs
alias ghrv='"$GH_BIN" run view'   # view a run (prompts when no id is given)
alias ghrvw='"$GH_BIN" run view --web'   # open a run in the browser
alias ghrw='"$GH_BIN" run watch --exit-status'   # watch a run, non-zero exit if it fails
alias ghrf='"$GH_BIN" run view --log-failed'   # logs of the failed steps only
alias ghrr='"$GH_BIN" run rerun --failed'   # rerun only the failed jobs

alias ghwl='"$GH_BIN" workflow list'   # list workflows
alias ghwr='"$GH_BIN" workflow run'   # trigger a workflow_dispatch run
alias ghcache='"$GH_BIN" cache list'   # list Actions caches

# ------------------------------------------------------------------------------
# Agent Ecosystem (Skills, Agent Tasks, Copilot CLI) — preview commands in gh
# ------------------------------------------------------------------------------
alias ghsk='"$GH_BIN" skill'   # agent skills: ghsk search | preview | update | publish
alias ghskl='"$GH_BIN" skill list'   # list installed skills
alias ghski='"$GH_BIN" skill install'   # install a skill from a repo

alias ghat='"$GH_BIN" agent-task'   # remote agent tasks: ghat create
alias ghatl='"$GH_BIN" agent-task list'   # list agent tasks
alias ghatv='"$GH_BIN" agent-task view'   # view an agent task session

alias ghcp='"$GH_BIN" copilot'   # run the GitHub Copilot CLI

# ------------------------------------------------------------------------------
# Repo, Browser, Releases, Gists & Cross-Repo Status
# ------------------------------------------------------------------------------
alias ghst='"$GH_BIN" status'   # issues, PRs and notifications across repos
alias ghb='"$GH_BIN" browse'   # open the repo (or a file / issue number) in the browser
alias ghbp='"$GH_BIN" browse --projects'   # open the repo's projects
alias ghbs='"$GH_BIN" browse --settings'   # open the repo's settings
alias ghbw='"$GH_BIN" browse --wiki'   # open the repo's wiki

alias ghrepov='"$GH_BIN" repo view'   # show the repo description and README
alias ghrepow='"$GH_BIN" repo view --web'   # open the repo in the browser
alias ghcl='"$GH_BIN" repo clone'   # clone a repo: ghcl OWNER/REPO
alias ghfork='"$GH_BIN" repo fork --clone=false'   # fork without cloning
alias ghsync='"$GH_BIN" repo sync'   # sync the local branch (or a fork) with its upstream

alias ghrel='"$GH_BIN" release list'   # list releases
alias ghrelv='"$GH_BIN" release view'   # view the latest release (or pass a tag)
alias ghgist='"$GH_BIN" gist create'   # create a secret gist (gh's default; add -p for public)

# ------------------------------------------------------------------------------
# Security, Governance, Auth & Secrets
# ------------------------------------------------------------------------------
alias ghau='"$GH_BIN" auth status'   # active account and token scopes
alias ghaus='"$GH_BIN" auth switch'   # switch the active GitHub account
alias ghrules='"$GH_BIN" ruleset list'   # list repo rulesets
alias ghattest='"$GH_BIN" attestation verify'   # verify an artifact's provenance
alias ghsec='"$GH_BIN" secret list'   # list secret names (values are never shown)
alias ghvar='"$GH_BIN" variable list'   # list Actions variables

# ------------------------------------------------------------------------------
# Smart Functions (fzf pickers, failure piping and structured JSON output)
# ------------------------------------------------------------------------------
# Drop same-named aliases from other alias files, or the definitions below fail to parse.
unalias ghpf ghrff ghcifail ghpctx ghmine ghget 2>/dev/null

# Fuzzy PR checkout: pick an open PR with fzf and check it out.
# Without fzf it prints the PR list instead.
ghpf() {
  local pr_num
  if command -v fzf >/dev/null 2>&1; then
    pr_num=$("$GH_BIN" pr list --limit 50 --json number,title,headRefName,author \
      --template '{{range .}}{{printf "#%-5v %-55.55s [%s] (@%s)\n" .number .title .headRefName .author.login}}{{end}}' \
      | fzf --height=45% --reverse --header="Select PR to checkout" \
      | awk '{sub(/^#/, "", $1); print $1}')
    if [ -n "$pr_num" ]; then
      "$GH_BIN" pr checkout "$pr_num" "$@"
    fi
  else
    "$GH_BIN" pr list
    printf '\nUsage: ghpco <number> (install fzf for an interactive picker)\n'
  fi
}

# Fuzzy failed-run log inspector: pick a recent failed run with fzf and print its failed-step
# logs. Without fzf it uses the most recent failed run.
ghrff() {
  local run_id
  if command -v fzf >/dev/null 2>&1; then
    run_id=$("$GH_BIN" run list --status failure --limit 20 \
      --json databaseId,workflowName,headBranch,displayTitle \
      --template '{{range .}}{{printf "%-12v %-24.24s [%-20.20s] %s\n" .databaseId .workflowName .headBranch .displayTitle}}{{end}}' \
      | fzf --height=40% --reverse --header="Select failed Actions run to inspect logs" \
      | awk '{print $1}')
  else
    run_id=$("$GH_BIN" run list --status failure --limit 1 --json databaseId --jq '.[0].databaseId')
  fi
  if [ -n "$run_id" ] && [ "$run_id" != "null" ]; then
    "$GH_BIN" run view "$run_id" --log-failed
  fi
}

# Failed-step logs of the latest failed run on the current git branch, on stdout for piping.
# Example: ghcifail | clq "Identify root cause and minimal fix"
ghcifail() {
  local branch run_id
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  if [ -z "$branch" ]; then
    echo "ghcifail: not inside a git repository" >&2
    return 1
  fi
  run_id=$("$GH_BIN" run list --branch "$branch" --status failure --limit 1 \
    --json databaseId --jq '.[0].databaseId')
  if [ -z "$run_id" ] || [ "$run_id" = "null" ]; then
    echo "No failed workflow runs found on branch: $branch" >&2
    return 1
  fi
  "$GH_BIN" run view "$run_id" --log-failed
}

# PR context bundle: one JSON object with the PR's metadata, changed files, reviews, comments
# and check results. Takes an optional PR number, URL or branch, plus extra flags such as --jq.
ghpctx() {
  "$GH_BIN" pr view "$@" \
    --json number,title,state,baseRefName,headRefName,body,files,reviews,comments,statusCheckRollup
}

# Everything waiting on you across GitHub: review requests, your open PRs, assigned issues
ghmine() {
  printf '=== Review Requested ===\n'
  "$GH_BIN" search prs --review-requested=@me --state=open
  printf '\n=== My Open PRs ===\n'
  "$GH_BIN" search prs --author=@me --state=open
  printf '\n=== Assigned Issues ===\n'
  "$GH_BIN" search issues --assignee=@me --state=open
}

# Authenticated, paginated REST GET, pretty-printed with jq when it is installed.
# Usage: ghget repos/cli/cli/releases/latest
ghget() {
  if command -v jq >/dev/null 2>&1; then
    "$GH_BIN" api --paginate "$@" | jq .
  else
    "$GH_BIN" api --paginate "$@"
  fi
}

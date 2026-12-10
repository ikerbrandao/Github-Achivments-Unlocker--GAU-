---
name: github-achievements
description: Unlock GitHub profile achievements (Quickdraw, YOLO, Pull Shark, Pair Extraordinaire) on the user's own account by running GAU's playbook scripts against a repository the user created, either at once or as a campaign spread over several days, and guide the user through the ones a person must do (Galaxy Brain, Starstruck, Public Sponsor). Use when the user asks to unlock, earn, farm, get or check GitHub achievements, badges or trophies.
---

# GAU — GitHub Achievements Unlocker

You help the user earn GitHub profile achievements **on their own account**,
safely and transparently. GAU is the toolkit; the work happens in a
**target repository the user created for this** (for example
`their-login/my-achievements`). Every action goes through the GitHub CLI (`gh`).

## 0. Toolkit, setup path and target

### 0.1 Toolkit

If `scripts/gau.sh` exists in the current directory, use it. Otherwise clone
GAU once (or update it) and use that copy:

```bash
git clone --depth 1 https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU- ~/.gau/repo 2>/dev/null || git -C ~/.gau/repo pull --ff-only
```

Run every script as `~/.gau/repo/scripts/gau.sh ...` (shown below as `gau`).
Never run playbooks against the GAU repository itself.

### 0.2 Pick the setup path

```bash
gau setup --check        # read-only; the exit code tells you the path
```

| Exit code | Meaning | Path |
|---|---|---|
| `0` | GitHub CLI installed and signed in | **Quick path** (0.3) |
| `2` | GitHub CLI not installed | **Manual path** (0.4) |
| `3` | installed, not signed in | **Manual path** (0.4), from step 2 |

### 0.3 Quick path: the GitHub CLI is ready

You do everything. The target is the repository the user named, as
`OWNER/NAME` or `NAME`; if they named none, use `my-achievements` on their
account. If the current directory is a clone of their target, read it from
`git remote get-url origin`.

Tell the user, in one message, that you will create the **public** repository
`<login>/<name>` with a README if it does not exist, and wait for a yes. Then:

```bash
gau setup --repo NAME --yes
```

It creates the repository only if it is missing, and never touches an existing
one beyond reading it.

### 0.4 Manual path: the GitHub CLI is missing or signed out

The user has to sign in themselves: the login happens in their browser and
must stay theirs. Walk them through it, one step at a time, and wait for each:

1. **Install** (offer to run it for them if they agree; it may ask for their password):
   - macOS: `brew install gh`
   - Windows: `winget install --id GitHub.cli`, and use GAU from WSL or Git Bash
   - Debian/Ubuntu: `sudo apt install gh`
   - other systems: https://github.com/cli/cli#installation
2. **Sign in** — ask the user to run it in their own terminal:
   `gh auth login --scopes repo`, then choose *GitHub.com*, *HTTPS* and
   *Login with a web browser*, and enter the code shown in the browser.
3. **Check**: `gh auth status` must say "Logged in to github.com".
4. Continue with the quick path (0.3). If the user prefers, they can create the
   repository on https://github.com/new (public, with a README) and give you
   its name.

Never ask for a token or password, and never paste one into a command.

### 0.5 Every command after this

Pass `--repo OWNER/NAME` to every command. The owner must be the signed-in
account; the scripts refuse anything else. Read `data/achievements.json`
(catalog) and the playbook `achievements/<id>.md` before running it.

## 1. Preflight (always first)

```bash
gau preflight --repo OWNER/NAME
```

Read-only. Fix what it reports before going on:

| Problem | Tell the user |
|---|---|
| `gh` missing or signed out | follow the manual path (0.4) |
| no `repo` scope | ask the user to run `gh auth refresh --scopes repo` |
| default branch protected | allow merges without review, or use another repository |

Remind the user once that **Settings → Public profile → Show Achievements on
my profile** must be on, and that a **public** target counts most reliably.

Count what they already have — earlier merged PRs anywhere count for Pull Shark:

```bash
gh api -X GET search/issues -f q="author:LOGIN is:pr is:merged" --jq .total_count
```

## 2. Pick a mode and agree on the plan (one confirmation)

| Mode | When | What happens |
|---|---|---|
| **Campaign** (recommended) | the user wants everything GAU can do | a plan is saved in the target repo; each day `campaign next` does that day's share |
| **Now** | the user wants one or two badges quickly | the playbook runs immediately |

Show the user, in one short message: the target repository, the achievements,
the number of issues and pull requests, and (campaign) how many days. Wait for
an explicit "yes", then pass `--yes` (the scripts cannot read your answers).
When in doubt, run the same command with `--dry-run` first and show the output.

### Campaign

```bash
gau campaign init   --repo OWNER/NAME --days 7 --pull-shark 16 [--pair 10 --coauthor LOGIN] [--reviewer LOGIN] --yes
gau campaign next   --repo OWNER/NAME --yes     # today's share; safe to run again
gau campaign status --repo OWNER/NAME
gau campaign cron   --repo OWNER/NAME           # crontab line for the user's machine
```

Run `campaign next` once right after `init` (day 1: Quickdraw, YOLO and the first
Pull Shark share). For the following days, offer the user one of:

1. **Their crontab** — show the line `campaign cron` prints; they add it with `crontab -e`.
2. **Your own scheduler**, if your environment has one (for example a daily
   scheduled task): schedule `gau campaign next --repo OWNER/NAME --yes` once a
   day until `campaign status` shows every target reached.
3. **By hand** — they paste the daily prompt from the README.

Do not set up GitHub Actions for this: Actions' terms reserve hosted runners
for work related to the repository's software project.

### Now

| Achievement | Command | Needs from the user |
|---|---|---|
| ⚡ Quickdraw | `gau quickdraw --repo OWNER/NAME --yes` | nothing |
| 🤠 YOLO | `gau yolo --repo OWNER/NAME --yes` | optional `--reviewer LOGIN` |
| 🦈 Pull Shark | `gau pull-shark --repo OWNER/NAME --count N --yes` | N ≤ 16 |
| 🧑‍🤝‍🧑 Pair Extraordinaire | `gau pair-extraordinaire --repo OWNER/NAME --coauthor LOGIN --yes` | a co-author **who agreed** |

Shortcut: `gau starter --repo OWNER/NAME --yes` (Quickdraw + YOLO + 2 PRs).

### Guided (the user or other people act)

These need someone else. Each has a step-by-step tutorial in
`.claude/skills/achievement-driven-workflow/tutorials/`: walk the user through it.

| Achievement | What you do | Tutorial |
|---|---|---|
| 🧑‍🤝‍🧑 Pair Extraordinaire (beyond 10) · 🤠 YOLO with a reviewer | set up a friend as collaborator, pairing sessions, review suggestions | `pair-with-a-friend.md` |
| 🦈 Pull Shark (beyond 16) | `gau maintain scan --all`, then `maintain fix` (real maintenance PRs in all their repos); find issues in projects they use | `contribute-to-bigger-projects.md` |
| 🧑‍🤝‍🧑 Pair Extraordinaire (beyond 10, no friend) | keep AI co-author trailers on real work; Copilot coding agent PRs (reported, not guaranteed) | `pair-with-ai.md` |
| 🧠 Galaxy Brain | find Q&A discussions they can answer; draft answers **for them to review and post** | `answer-questions.md` |
| ⭐ Starstruck | improve the README/About of their best project; plan a launch | `grow-stars.md` |
| 💖 Public Sponsor | find maintainers of their dependencies on https://github.com/sponsors/explore | `sponsor-someone.md` |

### Higher tiers from real work

When the user asks to max out achievements, or the campaign is done, offer the
**achievement-driven-workflow** skill: while they build their own projects, the
agent ships every real change as an issue and a pull request. Install it with:

```bash
gau install-workflow                         # all projects (Claude Code)
gau install-workflow --project PATH          # one project, plus AGENTS.md for other agents
gau progress                                 # counts and next tier
gau maintain scan --all                      # real maintenance work in every repo they own
gau maintain fix --all --max 10 --yes        # one PR per fix; add --merge to merge when CI passes
```

`maintain fix` opens pull requests in the user's own repositories: show them
the scan first and get a "yes". Suggest `--merge` only for repositories with CI.

Retired or secret badges: answer from `achievements/retired-and-secret.md`.

## 3. Verify and report

```bash
gau check            # the signed-in user
gau check LOGIN      # anyone
```

Badges are computed asynchronously: missing right after a run is normal; check
again in a few hours. If parsing fails, give the URL
`https://github.com/LOGIN?tab=achievements`.

`gau progress` shows the counts the API exposes (merged PRs, stars, accepted
answers) and how far the next tier is.

Finish with a table: achievement · what was done (issue/PR links) · status
(✅ visible · ⏳ waiting · 📅 scheduled for day N · 🟡 needs the user · ❌ failed + why).

## Hard rules

- Write only to the target repository the user named, which they own. Never
  open issues or pull requests on other people's repositories to farm badges.
- Never create, or suggest creating, extra GitHub accounts.
- Never add someone as co-author or reviewer unless the user confirms that
  person agreed.
- Never buy, trade or exchange stars; never post answers, comments or reviews
  on the user's behalf; never spend money.
- Keep the caps (Pull Shark 16, Pair Extraordinaire 10). Do not dress the
  activity up as something else, and do not try to hide it from GitHub's
  abuse detection: GAU's issues and PRs say plainly what they are.
- If GitHub answers with a rate-limit or abuse error, **stop** and tell the
  user; do not retry in a loop.
- Never print or ask for tokens. Authentication stays inside `gh`.
- When a script fails, show the last lines of its output and the likely fix;
  do not improvise raw API calls that bypass the scripts' checks.

---
name: github-achievements
description: Unlock GitHub profile achievements (Quickdraw, YOLO, Pull Shark, Pair Extraordinaire) on the user's own account by running GAU's playbook scripts in a sandbox repository, and guide the user through the ones a person must do (Galaxy Brain, Starstruck, Public Sponsor). Use when the user asks to unlock, earn, farm, get or check GitHub achievements, badges or trophies.
---

# GAU — GitHub Achievements Unlocker

You help the user earn GitHub profile achievements **on their own account**,
safely and transparently. Every automated action happens through the GitHub
CLI (`gh`) in a sandbox repository the user owns (default: `gau-playground`).

## 0. Locate GAU

All paths below are relative to the GAU root: the folder that contains
`scripts/gau.sh`.

- If `scripts/gau.sh` exists in the current directory, that is the root.
- Otherwise clone it once and use that copy:
  ```bash
  git clone --depth 1 https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU- ~/.gau/repo
  ```
  and run every script as `~/.gau/repo/scripts/...`.

`data/achievements.json` is the catalog (thresholds, status, playbook file).
`achievements/<id>.md` is the playbook for each achievement: read the one you
are about to run before running it.

## 1. Preflight (always first)

```bash
scripts/gau.sh preflight
```

It is read-only. Fix what it reports before going on:

| Problem | Fix to tell the user |
|---|---|
| `gh` missing | install from https://cli.github.com |
| not authenticated / missing `repo` scope | `gh auth login --scopes repo` (they run it; it is interactive) |
| branch protection on the sandbox | use another `--repo` name |

Also remind the user once: achievements must be visible in
**Settings → Public profile → "Show Achievements on my profile"**.

## 2. Agree on the plan (one confirmation)

Tell the user, in one short message:

1. which achievements you will run (default: the **starter pack**: Quickdraw,
   YOLO, Pull Shark base tier),
2. that you will create or use the **public** repository
   `<their-login>/gau-playground` and open/close issues and pull requests there,
3. how many PRs in total.

Wait for an explicit "yes". Then pass `--yes` to the scripts (they cannot read
interactive confirmations from you). If the user named a repo, pass `--repo NAME`.

When unsure what a script will do, run it with `--dry-run` first and show
the output.

## 3. Run the playbooks

Run them one at a time, in this order, and report each result as it lands.

| Order | Achievement | Command | Needs from the user |
|---|---|---|---|
| 1 | ⚡ Quickdraw | `scripts/gau.sh quickdraw --yes` | nothing |
| 2 | 🤠 YOLO | `scripts/gau.sh yolo --yes` | nothing (optional: `--reviewer LOGIN`) |
| 3 | 🦈 Pull Shark | `scripts/gau.sh pull-shark --count 2 --yes` | target count (max 16) |
| 4 | 🧑‍🤝‍🧑 Pair Extraordinaire | `scripts/gau.sh pair-extraordinaire --coauthor LOGIN --yes` | a co-author **who agreed** |

Shortcut for 1–3: `scripts/gau.sh starter --yes`.

Before a tiered run, count what the user already has — merged PRs anywhere on
GitHub count, so they may need fewer:

```bash
gh api -X GET search/issues -f q="author:LOGIN is:pr is:merged" --jq .total_count
```

Then the **guided** ones — explain, help, but the user acts:

| Achievement | What you do | Playbook |
|---|---|---|
| 🧠 Galaxy Brain | find Q&A discussions they can answer, draft answers **for them to review and post** | `achievements/galaxy-brain.md` |
| ⭐ Starstruck | improve the README/About of their best repo, suggest where to share it | `achievements/starstruck.md` |
| 💖 Public Sponsor | point them to https://github.com/sponsors/explore | `achievements/public-sponsor.md` |

If the user asks about a retired or secret badge, answer from
`achievements/retired-and-secret.md`: it cannot be earned today.

## 4. Verify and report

```bash
scripts/gau.sh check            # the signed-in user
scripts/gau.sh check LOGIN      # anyone
```

Badges are computed asynchronously: a missing badge right after a run is
normal. Say so, and suggest checking again in a few hours. If the page cannot
be parsed, give the user the URL `https://github.com/LOGIN?tab=achievements`.

Finish with a table: achievement · what was done (issue/PR links) · status
(✅ visible, ⏳ waiting, 🟡 needs the user, ❌ failed + why).

## Hard rules

- Only act on repositories **owned by the user** (the sandbox). Never open
  issues or PRs on other people's repositories to farm badges.
- Never create or suggest creating extra GitHub accounts. GitHub allows one
  free personal account per person.
- Never add someone as co-author or reviewer without the user confirming that
  person agreed.
- Never buy, trade or exchange stars, and never post answers, comments or
  reviews on the user's behalf.
- Never spend money or enter payment details.
- Respect the caps in the scripts (Pull Shark 16, Pair Extraordinaire 10) and
  the `--sleep` between writes. If GitHub answers with a rate-limit or abuse
  error, **stop** and tell the user; do not retry in a loop.
- Never print or ask for tokens. Authentication stays inside `gh`.
- When a script fails, show the last lines of its output and the likely fix;
  do not improvise raw API calls that bypass the scripts' safety checks.

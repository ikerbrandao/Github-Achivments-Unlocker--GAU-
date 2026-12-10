# 🦈 Pull Shark

| | |
|---|---|
| **How it's earned** | Have pull requests **merged** |
| **Tiers** | Base: 2 · 🥉 Bronze: 16 · 🥈 Silver: 128 · 🥇 Gold: 1024 |
| **GAU status** | 🟢 Automated up to Bronze (16) |
| **Script** | [`scripts/pull-shark.sh`](../scripts/pull-shark.sh) |

## Steps the agent runs

For each pull request (`--count N`, default 2):

1. Create branch `gau/pull-shark-*` from the default branch.
2. Update `.gau/pull-shark.md` with a timestamp in one commit.
3. Open a pull request and squash-merge it.
4. Delete the branch, wait `--sleep` seconds (default 3), repeat.

```bash
scripts/gau.sh pull-shark --repo YOUR_LOGIN/my-achievements            # base tier: 2 PRs
scripts/gau.sh pull-shark --repo YOUR_LOGIN/my-achievements --count 16 # bronze
scripts/gau.sh campaign init --repo YOUR_LOGIN/my-achievements --days 7  # or spread over a week
```

## Why stop at 16?

Silver (128) and Gold (1024) through empty PRs is noise on your profile and
can trip GitHub's abuse detection, which may flag or restrict an account
([Acceptable Use Policies](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies)).
For higher tiers, contribute for real: fix typos in docs, update dependencies
in your own projects, or send pull requests to projects you use. Every merged
PR anywhere on GitHub counts.

## Gotchas

- Merged PRs you already have count: check your profile first, you may need fewer.
- The count is updated asynchronously; allow a few hours.

## Beyond Bronze

- Run the maintenance sweep: `scripts/gau.sh maintain scan --all`, then
  `scripts/gau.sh maintain fix --all`. It finds real work in every repository you
  own (outdated GitHub Actions, missing Dependabot, README or license) and opens
  one pull request per fix.
- Install the **[achievement-driven-workflow](../.claude/skills/achievement-driven-workflow/SKILL.md)**
  skill: your agent ships every real change in your own projects as a pull request.
- Contribute to projects you use:
  **[tutorial: contribute to bigger projects](../.claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md)**.
- Track it: `scripts/gau.sh progress`.

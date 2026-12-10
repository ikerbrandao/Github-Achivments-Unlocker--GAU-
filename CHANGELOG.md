# Changelog

All notable changes to GAU are listed here. Dates are UTC.

## [0.5.0] — 2026-12-10

### Added
- `scripts/gau.sh setup`: checks git, the GitHub CLI and the login, then creates the
  target repository (`my-achievements` by default) if it does not exist. `--check`
  only reports which setup path applies (exit 0 quick, 2 CLI missing, 3 signed out).

### Changed
- Two setup paths, in the README and in the skill: the quick path (GitHub CLI already
  signed in: paste one prompt, the agent creates the repository and the campaign) and
  the manual path (install and sign in to the CLI once, then the same prompt).
- Default target repository renamed from `gau-playground` to `my-achievements`.

## [0.4.0] — 2026-12-10

### Added
- `scripts/gau.sh maintain scan|fix`: finds real maintenance work in every repository
  the user owns (GitHub Actions on old major versions, missing Dependabot, README or
  license) and opens one pull request per fix, optionally merging when checks pass.
  Idempotent: each fix has its own branch and is never proposed twice.
- Tutorial `pair-with-ai.md`: Pair Extraordinaire from real AI-assisted work
  (agent co-author trailers, Copilot coding agent), marked as reported, not guaranteed.
- Workflow skill: stacked pull requests for large features, AI co-author trailers kept
  on real work, weekly maintenance sweep.

### Changed
- README rewritten in a plainer style: no emoji, shields, spacers or animated banner;
  the section for running without an agent was removed.

### Removed
- `assets/badges/pull-shark-animated.gif`.

## [0.3.0] — 2026-12-10

### Added
- **Second skill: `achievement-driven-workflow`.** While the user builds their own
  projects, the agent ships every real change as an issue and a pull request,
  adds co-author trailers for people who paired (with consent), suggests upstream
  fixes and Discussions — the honest road to Silver and Gold tiers.
- **Step-by-step tutorials** for every achievement that needs other people:
  pair with a friend (Pair Extraordinaire, YOLO), contribute to bigger projects
  (Pull Shark), answer questions (Galaxy Brain), grow stars (Starstruck),
  sponsor someone (Public Sponsor).
- `scripts/gau.sh progress`: merged PRs, stars and accepted answers against the next tier.
- `scripts/gau.sh install-workflow [--project PATH]`: installs the new skill globally
  or into a project (with an `AGENTS.md` section for non-Claude agents).

### Changed
- README: "Max out every tier" table showing which path reaches each tier.

## [0.2.0] — 2026-12-10

### Added
- **Target repository flow**: the agent uses GAU as a toolkit (cloned to `~/.gau/repo`)
  and works in a repository the user created. `--repo OWNER/NAME` everywhere; GAU
  refuses repositories the signed-in account does not own.
- **Campaign mode** (`scripts/gau.sh campaign init|next|status|cron`): spreads the
  playbooks over N days. The plan lives in the target repository and progress is read
  back from its issues and pull requests, so `next` is safe to run any number of times.
- Real badge artwork for every achievement and tier in `assets/badges/`
  (from drknzz/GitHub-Achievements, MIT).
- Empty target repositories get a first commit automatically.

### Changed
- README redesigned around the three-step flow, with badge tables per tier and a
  section on how far GAU goes for each achievement.
- Scripts run on the bash 3.2 that ships with macOS.

## [0.1.0] — 2026-12-10

### Added
- Agent skill `.claude/skills/github-achievements/SKILL.md` plus `AGENTS.md` for other agents.
- Automated playbooks: **Quickdraw**, **YOLO**, **Pull Shark** (up to Bronze), **Pair Extraordinaire** (up to Bronze).
- Guided playbooks: **Galaxy Brain**, **Starstruck**, **Public Sponsor**.
- Catalog of retired, experimental and secret badges (`achievements/retired-and-secret.md`).
- `scripts/gau.sh` entry point, `preflight`, `check` (reads a profile's achievements) and `starter` pack.
- `--dry-run` on every script, offline smoke tests and CI (ShellCheck).
- README in English and Brazilian Portuguese.

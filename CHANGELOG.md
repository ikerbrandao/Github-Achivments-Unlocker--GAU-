# Changelog

All notable changes to GAU are listed here. Dates are UTC.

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

# Instructions for AI agents

This repository is **GAU — GitHub Achievements Unlocker**.

When the user asks to unlock, earn, check or learn about GitHub achievements,
read and follow [`.claude/skills/github-achievements/SKILL.md`](.claude/skills/github-achievements/SKILL.md).
It works for any agent that can run shell commands (Claude Code, Codex,
Cursor, Gemini CLI, Copilot agent mode, ...).

When changing this repository:

- Scripts are Bash and must pass `shellcheck -x scripts/*.sh tests/*.sh`.
- Run `tests/smoke.sh` (offline, dry-run) before committing.
- Keep `data/achievements.json`, `achievements/*.md`, `README.md` and
  `README.pt-BR.md` in sync when an achievement's status changes, and add a
  line to `CHANGELOG.md`.

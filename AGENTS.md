# Instructions for AI agents

This repository is **GAU — GitHub Achievements Unlocker**: a toolkit. Playbooks
run against a *target repository* the user created, never against this one.

When the user asks to unlock, earn, check or learn about GitHub achievements,
read and follow [`.claude/skills/github-achievements/SKILL.md`](.claude/skills/github-achievements/SKILL.md).
It works for any agent that can run shell commands (Claude Code, Codex,
Cursor, Gemini CLI, Copilot agent mode, ...).

When the user wants higher tiers from real work on their own projects, use
[`.claude/skills/achievement-driven-workflow/SKILL.md`](.claude/skills/achievement-driven-workflow/SKILL.md)
and its `tutorials/` (install it into their project with `scripts/gau.sh install-workflow`).
`scripts/gau.sh maintain` opens real maintenance pull requests across the user's own repositories.

When changing this repository:

- Scripts are Bash and must pass `shellcheck -x scripts/*.sh tests/*.sh`.
- Run `tests/smoke.sh` (offline, dry-run) before committing.
- The READMEs are generated: edit `tools/readme/*.tpl.md` (prose) or
  `tools/readme/tables.py` (achievement tables), then run
  `python3 tools/readme/render.py`. CI fails if they are out of date.
- Keep `data/achievements.json`, `achievements/*.md` and the README templates in
  sync when an achievement's status changes, and add a line to `CHANGELOG.md`.

# Contributing to GAU

Thanks for helping! The most valuable contributions are:

1. **New or changed achievements.** GitHub changes badges without notice. Open an
   issue with a screenshot, the date, and how it was earned (link to a
   community discussion if there is one).
2. **Playbooks that work.** A new script must be idempotent, support
   `--dry-run`, use only `gh api` (REST), stay inside the target repository the user owns
   repository, and respect the hard rules in
   [`SKILL.md`](.claude/skills/github-achievements/SKILL.md).
3. **Translations** of the README.

## Development

```bash
shellcheck -x scripts/*.sh tests/*.sh
tests/smoke.sh          # offline, no token needed
scripts/gau.sh quickdraw --dry-run
```

The READMEs are generated from `tools/readme/`: edit the templates or
`tables.py`, then run `python3 tools/readme/render.py` (CI checks they match).

When an achievement changes status, update together:
`data/achievements.json`, `achievements/<id>.md`, `tools/readme/` and `CHANGELOG.md`.

## What we will not merge

Anything that spams other people's repositories, creates or relies on extra
accounts, trades or buys stars, posts content on someone's behalf without
their review, or tries to evade GitHub's rate limits or abuse detection.

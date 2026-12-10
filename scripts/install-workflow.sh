#!/usr/bin/env bash
# Installs the achievement-driven-workflow skill, so the AI agent you code with
# ships your real work as issues and pull requests.
#
#   scripts/install-workflow.sh                 # for every project (Claude Code: ~/.claude/skills)
#   scripts/install-workflow.sh --project PATH  # into one project (+ AGENTS.md for other agents)

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

SKILL="achievement-driven-workflow"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.claude/skills/$SKILL"
MARK_BEGIN="<!-- gau:achievement-driven-workflow -->"
MARK_END="<!-- /gau:achievement-driven-workflow -->"

usage() {
  cat <<EOF
Install the achievement-driven-workflow skill.

Usage:
  scripts/install-workflow.sh                  install for all your projects (~/.claude/skills)
  scripts/install-workflow.sh --project PATH   install into one project: PATH/.claude/skills,
                                               plus a section in PATH/AGENTS.md so Codex,
                                               Cursor, Gemini CLI and others follow it too

Flags: --dry-run, -y/--yes, -h/--help
EOF
}

parse_common_flags "$@"
project=""
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --project)   project="${2:?--project needs a path}"; shift ;;
    --project=*) project="${1#*=}" ;;
    *)           die "unknown argument: $1" ;;
  esac
  shift
done
[[ -d "$SRC" ]] || die "skill not found at $SRC"

run() {
  if [[ "$DRY_RUN" == 1 ]]; then printf '%s[dry]%s %s\n' "$C_DIM" "$C_RESET" "$*" >&2; else "$@"; fi
}

if [[ -n "$project" ]]; then
  [[ -d "$project" ]] || die "no such folder: $project"
  project="$(cd "$project" && pwd)"
  dest="$project/.claude/skills/$SKILL"
else
  dest="$HOME/.claude/skills/$SKILL"
fi

step "Installing $SKILL"
log "to: $dest"
if [[ -e "$dest" ]]; then
  confirm "$dest exists. Replace it with this version?"
  run rm -rf "$dest"
fi
run mkdir -p "$(dirname "$dest")"
run cp -R "$SRC" "$dest"
ok "skill installed"

if [[ -n "$project" ]]; then
  agents="$project/AGENTS.md"
  section="$MARK_BEGIN
## Shipping changes (achievement-driven workflow)

When you commit, push or finish a task in this project, read and follow
[\`.claude/skills/$SKILL/SKILL.md\`](.claude/skills/$SKILL/SKILL.md):
one branch and one pull request per real change, issues for bugs and ideas,
co-author trailers for people who paired (with their consent).
$MARK_END"
  if [[ -f "$agents" ]] && grep -qF "$MARK_BEGIN" "$agents"; then
    ok "AGENTS.md already points to the skill"
  else
    if [[ "$DRY_RUN" == 1 ]]; then
      printf '%s[dry]%s append section to %s\n' "$C_DIM" "$C_RESET" "$agents" >&2
    else
      sep=""; [[ -s "$agents" ]] && sep=$'\n'
      printf '%s%s\n' "$sep" "$section" >>"$agents"
    fi
    ok "AGENTS.md now points other agents to the skill"
  fi
  log "Commit these files in your project (through a pull request, of course)."
fi

cat >&2 <<EOF

Next: open your agent in your project and say
  "Use the achievement-driven-workflow skill while we work on this project."
EOF

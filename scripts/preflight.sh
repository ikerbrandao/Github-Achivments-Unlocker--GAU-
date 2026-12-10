#!/usr/bin/env bash
# Checks that everything the playbooks need is in place. Read-only: it never
# writes to GitHub.
#
#   scripts/preflight.sh [--repo NAME]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
GAU preflight v$GAU_VERSION — read-only checks before running any playbook.

Usage: scripts/preflight.sh [--repo NAME]

$(common_flags_help)
EOF
}

parse_common_flags "$@"

step "Tools"
require_cmd git "Install git: https://git-scm.com"
ok "git $(git --version | awk '{print $3}')"
require_cmd gh "Install the GitHub CLI: https://cli.github.com"
ok "gh $(gh --version | head -1 | awk '{print $3}')"
if command -v curl >/dev/null 2>&1; then ok "curl (used by check.sh)"; else warn "curl not found: check.sh will not work"; fi

if [[ "$DRY_RUN" == 1 ]]; then
  warn "dry-run: skipping the checks that need GitHub"
  exit 0
fi

step "Authentication"
gh auth status >/dev/null 2>&1 || die "gh is not authenticated. Run: gh auth login --scopes repo"
login="$(current_login)"
ok "signed in as @$login"

scopes="$(gh api -i user 2>/dev/null | awk -F': ' 'tolower($1)=="x-oauth-scopes"{print $2}' | tr -d '\r')"
if [[ -z "$scopes" ]]; then
  warn "could not read token scopes (fine-grained token?). Make sure it can create repositories, issues and pull requests."
elif [[ ",$scopes," == *"repo"* || ",$scopes," == *"public_repo"* ]]; then
  ok "token scopes: $scopes"
else
  die "token lacks the 'repo' scope. Run: gh auth refresh --scopes repo"
fi

step "Target repository"
if repo_exists; then
  ok "https://github.com/$(full_repo) exists (default branch: $(default_branch))"
  protected="$(gh api "repos/$(full_repo)/branches/$(default_branch)" --jq .protected 2>/dev/null || echo unknown)"
  if [[ "$protected" == "true" ]]; then
    warn "the default branch is protected: YOLO and Pull Shark merges may be blocked"
  fi
else
  log "https://github.com/$(full_repo) does not exist yet. Create it at https://github.com/new, or the first playbook will create it"
fi

step "Profile"
log "Make sure achievements are visible: https://github.com/settings/profile -> 'Show Achievements on my profile'"
log "Your achievements page: https://github.com/$login?tab=achievements"

printf '\n%sReady.%s Next: scripts/gau.sh campaign init --repo %s\n' "$C_GREEN" "$C_RESET" "$(full_repo)" >&2

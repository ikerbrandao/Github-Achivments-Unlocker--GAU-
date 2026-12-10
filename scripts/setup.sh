#!/usr/bin/env bash
# One-step setup for people who already use the GitHub CLI: checks the tools
# and the login, then creates the target repository if it does not exist.
#
#   scripts/setup.sh [--repo NAME] [--private] [--yes]
#   scripts/setup.sh --check [--repo NAME]   # read-only: which setup path applies?
#
# Exit codes: 0 ready · 2 GitHub CLI missing · 3 not signed in · 1 other error.
# An agent can branch on them: 2 and 3 mean "take the manual setup path".

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
Setup — get a target repository ready in one step (GitHub CLI required).

Usage: scripts/setup.sh [--repo NAME] [--private] [--yes]
       scripts/setup.sh --check [--repo NAME]

  --check   read-only: report tools, login and whether the repository exists

Creates <your-login>/${GAU_DEFAULT_REPO} (or --repo NAME) as a public repository
with a README, unless it already exists. Nothing else is written.

Exit codes: 0 ready, 2 GitHub CLI not installed, 3 GitHub CLI not signed in.

$(common_flags_help)
EOF
}

parse_common_flags "$@"
check_only=0
for arg in "${REST[@]+"${REST[@]}"}"; do
  case "$arg" in
    --check) check_only=1 ;;
    *)       die "unknown argument: $arg" ;;
  esac
done

manual_path() {
  cat >&2 <<'EOF'

This is the manual setup path. Do it once:

  1. Install the GitHub CLI
       macOS:          brew install gh
       Windows:        winget install --id GitHub.cli   (run GAU from WSL or Git Bash)
       Debian/Ubuntu:  sudo apt install gh
       other systems:  https://github.com/cli/cli#installation
  2. Sign in:          gh auth login --scopes repo
       choose GitHub.com, HTTPS, and "Login with a web browser"
  3. Check:            gh auth status

Then paste the quick-start prompt again.
EOF
}

step "Tools"
require_cmd git "Install git: https://git-scm.com/downloads"
ok "git found"
if ! command -v gh >/dev/null 2>&1; then
  printf '%s[fail]%s the GitHub CLI (gh) is not installed\n' "$C_RED" "$C_RESET" >&2
  manual_path; exit 2
fi
ok "gh found"

step "GitHub login"
if [[ "$DRY_RUN" != 1 || $check_only == 1 ]] && ! gh auth status >/dev/null 2>&1; then
  printf '%s[fail]%s the GitHub CLI is installed but not signed in\n' "$C_RED" "$C_RESET" >&2
  manual_path; exit 3
fi
check_owner
ok "signed in as @$(current_login)"

step "Target repository"
if [[ $check_only == 1 ]]; then
  if gh api "repos/$(full_repo)" --jq .full_name >/dev/null 2>&1; then
    ok "https://github.com/$(full_repo) exists"
  else
    log "$(full_repo) does not exist yet: 'scripts/gau.sh setup' will create it"
  fi
  printf '\n%sQuick path available:%s the GitHub CLI is ready.\n' "$C_GREEN" "$C_RESET" >&2
  exit 0
fi
ensure_repo

printf '\n%sReady:%s https://github.com/%s\n' "$C_GREEN" "$C_RESET" "$(full_repo)" >&2
log "Next: scripts/gau.sh campaign init --repo $(full_repo)"

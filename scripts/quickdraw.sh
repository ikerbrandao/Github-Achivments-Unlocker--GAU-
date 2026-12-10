#!/usr/bin/env bash
# Quickdraw: close an issue or a pull request within 5 minutes of opening it.
#
#   scripts/quickdraw.sh [--repo NAME] [--dry-run] [--yes]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
Quickdraw — opens an issue in your sandbox repository and closes it at once.

Usage: scripts/quickdraw.sh [flags]

$(common_flags_help)
EOF
}

parse_common_flags "$@"
[[ ${#REST[@]} -eq 0 ]] || die "unknown argument: ${REST[0]}"

require_gh
step "Quickdraw on $(full_repo)"
ensure_repo

title="GAU: Quickdraw $(stamp)"
body="Opened and closed within seconds by [GAU](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) to unlock the **Quickdraw** achievement."

number="$(api .number POST "repos/$(full_repo)/issues" -f title="$title" -f body="$body")"
ok "opened issue #$number"

api .state PATCH "repos/$(full_repo)/issues/$number" -f state=closed -f state_reason=completed >/dev/null
ok "closed issue #$number"

record_run quickdraw "issue #$number"
log "Done: https://github.com/$(full_repo)/issues/$number"
log "Quickdraw usually appears within minutes; it can take a few hours."

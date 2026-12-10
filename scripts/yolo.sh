#!/usr/bin/env bash
# YOLO: merge a pull request without a code review.
#
# Community reports disagree on whether a review must have been *requested*.
# The most reliable recipe: request a review from a collaborator, then merge
# before they review. Without --reviewer the script merges straight away,
# which works for many accounts.
#
#   scripts/yolo.sh [--reviewer LOGIN] [--repo NAME] [--dry-run] [--yes]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
YOLO — opens a pull request in your sandbox repository and merges it with no review.

Usage: scripts/yolo.sh [--reviewer LOGIN] [flags]

  --reviewer LOGIN  request a review from this collaborator first, then merge
                    before they answer (most reliable). The account must have
                    accepted an invitation to collaborate on the sandbox repo.
                    Never create a second account for this: ask a friend.

$(common_flags_help)
EOF
}

parse_common_flags "$@"
reviewer=""
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --reviewer)   reviewer="${2:?--reviewer needs a value}"; shift ;;
    --reviewer=*) reviewer="${1#*=}" ;;
    *)            die "unknown argument: $1" ;;
  esac
  shift
done
reviewer="${reviewer#@}"
[[ -z "$reviewer" || "$reviewer" =~ ^[A-Za-z0-9-]+$ ]] || die "invalid login: $reviewer"

require_gh
step "YOLO on $(full_repo)"
ensure_repo

if [[ -n "$reviewer" && "$DRY_RUN" != 1 ]]; then
  if ! gh api "repos/$(full_repo)/collaborators/$reviewer" >/dev/null 2>&1; then
    warn "@$reviewer is not a collaborator on $(full_repo) yet."
    log  "Invite them: gh api -X PUT repos/$(full_repo)/collaborators/$reviewer -f permission=push"
    die  "then ask them to accept the invitation and run this again"
  fi
fi

number="$(pr_cycle yolo "GAU: YOLO" "$reviewer")"
if [[ -n "$reviewer" ]]; then
  ok "merged PR #$number with a pending review request to @$reviewer"
else
  ok "merged PR #$number without any review"
fi
record_run yolo "PR #$number${reviewer:+ reviewer=$reviewer}"

log "Done: https://github.com/$(full_repo)/pull/$number"
log "No badge after a few hours? Run again with --reviewer <a friend's login>."

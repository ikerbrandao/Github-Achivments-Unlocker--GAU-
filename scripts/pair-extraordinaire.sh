#!/usr/bin/env bash
# Pair Extraordinaire: be a co-author on a merged pull request.
# Tiers: 1 (base), 10 (bronze), 24 (silver), 48 (gold) merged PRs.
#
# The co-author must be a real person who agreed to it: their GitHub account
# gets credited for your commit.
#
#   scripts/pair-extraordinaire.sh --coauthor LOGIN [--count N] [flags]
#   scripts/pair-extraordinaire.sh --coauthor "Name <email>" [--count N] [flags]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

MAX_COUNT=10

usage() {
  cat <<EOF
Pair Extraordinaire — merges pull requests whose commit carries a
Co-authored-by trailer for a collaborator who agreed to it.

Usage: scripts/pair-extraordinaire.sh --coauthor LOGIN|"Name <email>" [--count N] [flags]

  --coauthor X   a GitHub login (its no-reply address is looked up for you)
                 or "Name <email>" with an email on that person's account
  --count N      merged pull requests (default: 1, the base tier; max: $MAX_COUNT)

$(common_flags_help)
EOF
}

parse_common_flags "$@"
coauthor=""; count=1
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --coauthor)   coauthor="${2:?--coauthor needs a value}"; shift ;;
    --coauthor=*) coauthor="${1#*=}" ;;
    --count)      count="${2:?--count needs a value}"; shift ;;
    --count=*)    count="${1#*=}" ;;
    *)            die "unknown argument: $1" ;;
  esac
  shift
done
[[ -n "$coauthor" ]] || { usage; die "--coauthor is required"; }
[[ "$count" =~ ^[0-9]+$ && "$count" -ge 1 ]] || die "--count must be a positive whole number"
[[ "$count" -le "$MAX_COUNT" ]] || die "--count is capped at $MAX_COUNT (Bronze); see achievements/pair-extraordinaire.md"

require_gh

# Build the trailer.
if [[ "$coauthor" == *"<"*"@"*">"* ]]; then
  trailer="Co-authored-by: $coauthor"
else
  login="${coauthor#@}"
  [[ "$login" =~ ^[A-Za-z0-9-]+$ ]] || die "invalid login: $login"
  [[ "$login" != "$(current_login)" ]] || die "you cannot co-author with yourself: pick a collaborator"
  if [[ "$DRY_RUN" == 1 ]]; then
    id="12345678"; name="$login"
  else
    id="$(gh api "users/$login" --jq .id)" || die "GitHub user @$login not found"
    name="$(gh api "users/$login" --jq '.name // .login')"
  fi
  trailer="Co-authored-by: $name <$id+$login@users.noreply.github.com>"
fi

step "Pair Extraordinaire on $(full_repo): $count merged pull request(s)"
log "trailer: $trailer"
ensure_repo
confirm "Credit this co-author on $count merged pull request(s) in $(full_repo)? They must have agreed."

for ((i = 1; i <= count; i++)); do
  number="$(pr_cycle pair-extraordinaire "GAU: Pair Extraordinaire $i/$count" "" "$trailer")"
  ok "merged co-authored PR #$number ($i/$count)"
  record_run pair-extraordinaire "PR #$number"
  if [[ $i -lt $count ]]; then pause; fi
done

log "Done: https://github.com/$(full_repo)/pulls?q=is%3Amerged"
log "Both you and your co-author are credited. Allow up to a few hours."

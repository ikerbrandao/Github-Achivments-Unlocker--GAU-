#!/usr/bin/env bash
# Pull Shark: have pull requests merged.
# Tiers: 2 (base), 16 (bronze), 128 (silver), 1024 (gold) merged PRs.
#
#   scripts/pull-shark.sh [--count N] [--repo NAME] [--dry-run] [--yes]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

# Above this, merged PRs stop being a sandbox experiment and start looking like
# spam. Higher tiers should come from real contributions.
MAX_COUNT=16

usage() {
  cat <<EOF
Pull Shark — opens and merges N small pull requests in your sandbox repository.

Usage: scripts/pull-shark.sh [--count N] [flags]

  --count N       pull requests to merge (default: 2, the base tier; max: $MAX_COUNT)

Already-merged PRs anywhere on GitHub count, so you may need fewer than N.

$(common_flags_help)
EOF
}

parse_common_flags "$@"
count=2
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --count)   count="${2:?--count needs a value}"; shift ;;
    --count=*) count="${1#*=}" ;;
    *)         die "unknown argument: $1" ;;
  esac
  shift
done
[[ "$count" =~ ^[0-9]+$ && "$count" -ge 1 ]] || die "--count must be a positive whole number"
if [[ "$count" -gt "$MAX_COUNT" ]]; then
  die "--count is capped at $MAX_COUNT (Bronze). Silver and Gold should come from real contributions; see achievements/pull-shark.md"
fi

require_gh
step "Pull Shark on $(full_repo): $count merged pull request(s)"
ensure_repo
confirm "Open and merge $count pull request(s) in $(full_repo)?"

for ((i = 1; i <= count; i++)); do
  number="$(pr_cycle pull-shark "GAU: Pull Shark $i/$count")"
  ok "merged PR #$number ($i/$count)"
  record_run pull-shark "PR #$number"
  if [[ $i -lt $count ]]; then pause; fi
done

log "Done: https://github.com/$(full_repo)/pulls?q=is%3Amerged"
log "Pull Shark is computed asynchronously; allow up to a few hours."

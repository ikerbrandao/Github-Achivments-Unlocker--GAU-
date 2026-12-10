#!/usr/bin/env bash
# Shows how far an account is from the next tier of each measurable achievement.
# Read-only. Uses the GitHub API (REST search + one GraphQL query).
#
#   scripts/progress.sh [LOGIN]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
Progress — current count and next tier for the achievements GitHub's API can measure.

Usage: scripts/progress.sh [LOGIN]

  LOGIN   defaults to the account gh is signed in to

Measured: Pull Shark (merged PRs), Starstruck (stars of your most-starred repo),
Galaxy Brain (accepted Discussions answers). Others have no public counter:
use scripts/gau.sh check to see which badges your profile shows.
EOF
}

parse_common_flags "$@"
login=""
for arg in "${REST[@]+"${REST[@]}"}"; do
  case "$arg" in
    -*) die "unknown argument: $arg" ;;
    *)  login="${arg#@}" ;;
  esac
done
require_cmd gh "Install the GitHub CLI: https://cli.github.com"
[[ -n "$login" ]] || { require_gh; login="$(current_login)"; }
[[ "$login" =~ ^[A-Za-z0-9-]+$ ]] || die "invalid login: $login"

# ---------- measurements ----------------------------------------------------

merged_prs() {
  [[ "$DRY_RUN" == 1 ]] && { echo 21; return; }
  gh api -X GET search/issues -f q="author:$login is:pr is:merged" --jq .total_count 2>/dev/null || echo "?"
}

max_stars() {
  [[ "$DRY_RUN" == 1 ]] && { echo 9; return; }
  local page=1 out best=0 n
  while :; do
    out="$(gh api "users/$login/repos?type=owner&per_page=100&page=$page" \
      --jq '.[] | select(.fork | not) | .stargazers_count' 2>/dev/null)" || { echo "?"; return; }
    [[ -z "$out" ]] && break
    n="$(printf '%s\n' "$out" | sort -n | tail -1)"
    (( n > best )) && best=$n
    (( $(printf '%s\n' "$out" | grep -c .) < 100 )) && break
    page=$((page + 1))
  done
  echo "$best"
}

accepted_answers() {
  [[ "$DRY_RUN" == 1 ]] && { echo 3; return; }
  # shellcheck disable=SC2016 # $login is a GraphQL variable, not a shell one
  gh api graphql -F login="$login" \
    -f query='query($login: String!) { user(login: $login) { repositoryDiscussionComments(onlyAnswers: true) { totalCount } } }' \
    --jq '.data.user.repositoryDiscussionComments.totalCount' 2>/dev/null || echo "?"
}

# ---------- display ---------------------------------------------------------

TIER_NAMES=(Base Bronze Silver Gold)

# show NAME COUNT T1 T2 T3 T4 GUIDE
show() {
  local name="$1" count="$2" guide="$7"; shift 2
  local tiers=("$1" "$2" "$3" "$4")
  if [[ "$count" == "?" ]]; then
    printf '  %-20s %s\n' "$name" "could not measure (API unavailable)"
    return
  fi
  local reached="none" next="" goal=0 i
  for i in 0 1 2 3; do
    if (( count >= tiers[i] )); then reached="${TIER_NAMES[i]}"; else next="${TIER_NAMES[i]}"; goal=${tiers[i]}; break; fi
  done
  local bar="" width=20 filled
  if [[ -n "$next" ]]; then
    filled=$(( count * width / goal ))
  else
    filled=$width
  fi
  for ((i = 0; i < width; i++)); do
    if (( i < filled )); then bar+="█"; else bar+="░"; fi
  done
  if [[ -n "$next" ]]; then
    printf '  %-20s %s %5s / %-5s  now: %-6s next: %-6s (%s to go)\n' \
      "$name" "$bar" "$count" "$goal" "$reached" "$next" "$(( goal - count ))"
  else
    printf '  %-20s %s %5s          now: Gold 🥇\n' "$name" "$bar" "$count"
  fi
  printf '  %-20s %s%s%s\n' "" "$C_DIM" "$guide" "$C_RESET"
}

step "Achievement progress of @$login"
show "🦈 Pull Shark"   "$(merged_prs)"       2 16 128 1024 "more: your projects (achievement-driven-workflow) + tutorials/contribute-to-bigger-projects.md"
show "⭐ Starstruck"   "$(max_stars)"        16 128 512 4096 "more: tutorials/grow-stars.md"
show "🧠 Galaxy Brain" "$(accepted_answers)" 2 8 16 32 "more: tutorials/answer-questions.md"
printf '\n' >&2
log "Pair Extraordinaire, YOLO, Quickdraw and Public Sponsor have no public counter: run scripts/gau.sh check $login"
log "Tutorials: .claude/skills/achievement-driven-workflow/tutorials/"

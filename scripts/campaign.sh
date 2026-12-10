#!/usr/bin/env bash
# Campaign: spread the playbooks over several days instead of one burst.
#
#   scripts/campaign.sh init  --repo OWNER/NAME [--days 7] [--pull-shark 16]
#                             [--pair 10 --coauthor LOGIN] [--reviewer LOGIN]
#   scripts/campaign.sh next  --repo OWNER/NAME     # do today's share (idempotent)
#   scripts/campaign.sh status --repo OWNER/NAME
#   scripts/campaign.sh cron  --repo OWNER/NAME     # print a crontab line for 'next'
#
# The plan lives in the target repository itself (.gau/campaign.conf), and
# progress is read back from the repository's issues and pull requests, so
# 'next' can run from any machine, any number of times a day, and only ever
# does what is still due today.

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PLAN_PATH="$GAU_MARKER_DIR/campaign.conf"
PULL_SHARK_CAP=16
PAIR_CAP=10
DAY=86400

usage() {
  cat <<EOF
Campaign — spreads GAU playbooks over several days.

Usage:
  scripts/campaign.sh init   --repo OWNER/NAME [options]   write the plan to the repository
  scripts/campaign.sh next   --repo OWNER/NAME             run what is due today (safe to repeat)
  scripts/campaign.sh status --repo OWNER/NAME             show progress
  scripts/campaign.sh cron   --repo OWNER/NAME             print a crontab line that runs 'next' daily

Options for init:
  --days N          length of the campaign in days (default 7, 1-30)
  --pull-shark N    pull requests to merge for Pull Shark (default $PULL_SHARK_CAP, max $PULL_SHARK_CAP)
  --pair N          co-authored pull requests (default 0, max $PAIR_CAP; needs --coauthor)
  --coauthor X      co-author LOGIN or "Name <email>" who agreed to be credited
  --reviewer LOGIN  collaborator to request a review from for YOLO (optional)

Day 1 runs Quickdraw and YOLO; Pull Shark and Pair Extraordinaire are split
evenly across the days.

$(common_flags_help)
EOF
}

sub="${1:-}"; [[ $# -gt 0 ]] && shift
case "$sub" in
  init|next|status|cron) ;;
  ""|-h|--help|help) usage; exit 0 ;;
  *) usage >&2; die "unknown subcommand: $sub" ;;
esac

parse_common_flags "$@"
days=7; pull_shark=$PULL_SHARK_CAP; pair=0; coauthor=""; reviewer=""
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --days)       days="${2:?}"; shift ;;
    --pull-shark) pull_shark="${2:?}"; shift ;;
    --pair)       pair="${2:?}"; shift ;;
    --coauthor)   coauthor="${2:?}"; shift ;;
    --reviewer)   reviewer="${2:?}"; shift ;;
    *)            die "unknown argument: $1" ;;
  esac
  shift
done

int_between() { [[ "$1" =~ ^[0-9]+$ ]] && (( $1 >= $2 && $1 <= $3 )); }

now="$(date -u +%s)"
today_iso="$(date -u +%Y-%m-%dT00:00:00Z)"

# ---------- plan ------------------------------------------------------------

# Reads .gau/campaign.conf from the repository into plan_* variables.
# Only whitelisted keys are accepted; the file is never executed.
read_plan() {
  local text
  if [[ "$DRY_RUN" == 1 ]]; then
    text=$'version=1\nstart='"$(( now - now % DAY ))"$'\ndays=7\nquickdraw=1\nyolo=1\npull_shark=16\npair=0\ncoauthor=\nreviewer='
  else
    text="$(gh api "repos/$(full_repo)/contents/$PLAN_PATH" --jq .content 2>/dev/null | base64 --decode 2>/dev/null)" \
      || die "no campaign in $(full_repo). Start one with: scripts/gau.sh campaign init --repo $(full_repo)"
  fi
  plan_start=""; plan_days=""; plan_quickdraw=0; plan_yolo=0; plan_pull_shark=0
  plan_pair=0; plan_coauthor=""; plan_reviewer=""
  local key value
  while IFS='=' read -r key value; do
    case "$key" in
      start)      plan_start="$value" ;;
      days)       plan_days="$value" ;;
      quickdraw)  plan_quickdraw="$value" ;;
      yolo)       plan_yolo="$value" ;;
      pull_shark) plan_pull_shark="$value" ;;
      pair)       plan_pair="$value" ;;
      coauthor)   plan_coauthor="$value" ;;
      reviewer)   plan_reviewer="$value" ;;
    esac
  done <<<"$text"
  [[ "$plan_start" =~ ^[0-9]+$ ]] || die "corrupt plan: start"
  int_between "$plan_days" 1 30 || die "corrupt plan: days"
  int_between "$plan_pull_shark" 0 "$PULL_SHARK_CAP" || die "corrupt plan: pull_shark"
  int_between "$plan_pair" 0 "$PAIR_CAP" || die "corrupt plan: pair"
}

# ---------- progress (read back from GitHub) --------------------------------

# Merge timestamps of GAU pull requests for one playbook, one per line.
merged_prs() {
  [[ "$DRY_RUN" == 1 ]] && return 0
  local prefix="gau/$1-" page=1 rows
  while :; do
    rows="$(gh api "repos/$(full_repo)/pulls?state=closed&per_page=100&page=$page" \
      --jq '.[] | [.head.ref, (.merged_at // "-")] | @tsv')"
    [[ -z "$rows" ]] && break
    printf '%s\n' "$rows" | awk -F'\t' -v p="$prefix" 'index($1, p) == 1 && $2 != "-" { print $2 }'
    (( $(printf '%s\n' "$rows" | grep -c .) < 100 )) && break
    page=$((page + 1))
  done
  return 0
}

closed_quickdraw_issues() {
  [[ "$DRY_RUN" == 1 ]] && return 0
  gh api "repos/$(full_repo)/issues?state=closed&per_page=100" \
    --jq '.[] | select(.pull_request == null) | select(.title | startswith("GAU: Quickdraw")) | .closed_at'
}

count_lines() { grep -c . || true; }
count_since() { awk -v t="$1" '$0 >= t' | grep -c . || true; }

# done_total done_today for one playbook
progress() {
  local stamps
  case "$1" in
    quickdraw) stamps="$(closed_quickdraw_issues)" ;;
    *)         stamps="$(merged_prs "$1")" ;;
  esac
  printf '%s %s' "$(printf '%s' "$stamps" | count_lines)" "$(printf '%s' "$stamps" | count_since "$today_iso")"
}

# Share due today: spread what remains evenly over the days left.
due_today() {
  local target="$1" total="$2" today="$3"
  local day_index=$(( (now - plan_start) / DAY ))
  local days_left=$(( plan_days - day_index )); (( days_left < 1 )) && days_left=1
  local remaining_at_dawn=$(( target - total + today ))
  (( remaining_at_dawn <= 0 )) && { echo 0; return; }
  local share=$(( (remaining_at_dawn + days_left - 1) / days_left ))
  local due=$(( share - today ))
  (( due < 0 )) && due=0
  (( due > target - total )) && due=$(( target - total ))
  echo "$due"
}

# ---------- subcommands -----------------------------------------------------

cmd_init() {
  int_between "$days" 1 30 || die "--days must be between 1 and 30"
  int_between "$pull_shark" 0 "$PULL_SHARK_CAP" || die "--pull-shark must be between 0 and $PULL_SHARK_CAP"
  int_between "$pair" 0 "$PAIR_CAP" || die "--pair must be between 0 and $PAIR_CAP"
  (( pair == 0 )) || [[ -n "$coauthor" ]] || die "--pair needs --coauthor (a person who agreed)"
  [[ "$coauthor" != *$'\n'* && "$reviewer" != *$'\n'* ]] || die "invalid co-author or reviewer"

  ensure_repo
  local start=$(( now - now % DAY ))
  local plan
  plan="$(cat <<EOF
# GAU campaign plan. Edit with care: 'scripts/gau.sh campaign next' reads it.
version=1
start=$start
days=$days
quickdraw=1
yolo=1
pull_shark=$pull_shark
pair=$pair
coauthor=$coauthor
reviewer=${reviewer#@}
EOF
)"
  step "Campaign for $(full_repo)"
  printf '%s\n' "$plan" | sed 's/^/    /' >&2
  local per_day=$(( (pull_shark + days - 1) / days ))
  log "about $per_day Pull Shark PR(s) per day over $days day(s); Quickdraw and YOLO on day 1"
  confirm "Write this plan to $(full_repo)/$PLAN_PATH?"
  put_file "$(default_branch)" "$PLAN_PATH" "$plan"$'\n' "GAU: campaign plan ($days days)"
  ok "plan saved. Run 'scripts/gau.sh campaign next --repo $(full_repo)' once a day."
}

cmd_status() {
  read_plan
  local day=$(( (now - plan_start) / DAY + 1 ))
  step "Campaign on $(full_repo) — day $day of $plan_days"
  local id target total today
  for id in quickdraw yolo pull-shark pair-extraordinaire; do
    case "$id" in
      quickdraw) target=$plan_quickdraw ;;
      yolo) target=$plan_yolo ;;
      pull-shark) target=$plan_pull_shark ;;
      pair-extraordinaire) target=$plan_pair ;;
    esac
    (( target > 0 )) || continue
    read -r total today <<<"$(progress "$id")"
    printf '  %-20s %3s / %-3s  (today: %s, due today: %s)\n' \
      "$id" "$total" "$target" "$today" "$(due_today "$target" "$total" "$today")" >&2
  done
}

cmd_next() {
  read_plan
  local day=$(( (now - plan_start) / DAY + 1 ))
  step "Campaign on $(full_repo) — day $day of $plan_days"
  local flags=(--repo "$(full_repo)" --yes --sleep "$SLEEP_SECONDS")
  [[ "$DRY_RUN" == 1 ]] && flags+=(--dry-run)
  local total today due did=0

  read -r total today <<<"$(progress quickdraw)"
  if (( plan_quickdraw > 0 && total == 0 )); then
    "$here/quickdraw.sh" "${flags[@]}"; did=1
  fi

  read -r total today <<<"$(progress yolo)"
  if (( plan_yolo > 0 && total == 0 )); then
    "$here/yolo.sh" "${flags[@]}" ${plan_reviewer:+--reviewer "$plan_reviewer"}; did=1
  fi

  read -r total today <<<"$(progress pull-shark)"
  due="$(due_today "$plan_pull_shark" "$total" "$today")"
  if (( due > 0 )); then
    log "Pull Shark: $total/$plan_pull_shark done, $due due today"
    "$here/pull-shark.sh" "${flags[@]}" --count "$due"; did=1
  fi

  if (( plan_pair > 0 )); then
    read -r total today <<<"$(progress pair-extraordinaire)"
    due="$(due_today "$plan_pair" "$total" "$today")"
    if (( due > 0 )); then
      log "Pair Extraordinaire: $total/$plan_pair done, $due due today"
      "$here/pair-extraordinaire.sh" "${flags[@]}" --coauthor "$plan_coauthor" --count "$due"; did=1
    fi
  fi

  if (( did == 0 )); then
    ok "nothing due today. Next run tomorrow (UTC)."
  fi
}

cmd_cron() {
  local gau_root; gau_root="$(cd "$here/.." && pwd)"
  # A fixed, random time of day for this machine; cron jobs should not all fire at :00.
  local minute=$(( RANDOM % 60 )) hour=$(( 9 + RANDOM % 12 ))
  step "Add this line with 'crontab -e' (runs once a day at $(printf '%02d:%02d' "$hour" "$minute") local time)"
  # shellcheck disable=SC2016 # $HOME is for cron to expand
  printf '%s %s * * * mkdir -p "$HOME/.gau" && cd %q && scripts/gau.sh campaign next --repo %q --yes >> "$HOME/.gau/campaign.log" 2>&1\n' \
    "$minute" "$hour" "$gau_root" "$(full_repo)"
  log "cron runs without your shell profile: if gh cannot find its login there, run 'gh auth status' in cron or set GH_TOKEN."
}

require_gh
"cmd_$sub"

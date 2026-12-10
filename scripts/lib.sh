#!/usr/bin/env bash
# Shared helpers for GAU playbook scripts.
# Every script sources this file. Nothing here talks to GitHub on load.

set -euo pipefail

GAU_VERSION="0.5.0"
GAU_DEFAULT_REPO="my-achievements"
GAU_MARKER_DIR=".gau"

# ---------- output ----------------------------------------------------------

if [[ -t 2 && -z "${NO_COLOR:-}" ]]; then
  C_RESET=$'\033[0m'; C_BOLD=$'\033[1m'; C_DIM=$'\033[2m'
  C_RED=$'\033[31m'; C_GREEN=$'\033[32m'; C_YELLOW=$'\033[33m'; C_BLUE=$'\033[34m'
else
  C_RESET=""; C_BOLD=""; C_DIM=""; C_RED=""; C_GREEN=""; C_YELLOW=""; C_BLUE=""
fi

log()  { printf '%s[gau]%s %s\n' "$C_BLUE" "$C_RESET" "$*" >&2; }
ok()   { printf '%s[ ok]%s %s\n' "$C_GREEN" "$C_RESET" "$*" >&2; }
warn() { printf '%s[warn]%s %s\n' "$C_YELLOW" "$C_RESET" "$*" >&2; }
die()  { printf '%s[fail]%s %s\n' "$C_RED" "$C_RESET" "$*" >&2; exit 1; }
step() { printf '\n%s==> %s%s\n' "$C_BOLD" "$*" "$C_RESET" >&2; }

# ---------- options ---------------------------------------------------------

DRY_RUN="${GAU_DRY_RUN:-0}"
ASSUME_YES="${GAU_YES:-0}"
REPO_NAME="${GAU_REPO:-$GAU_DEFAULT_REPO}"
REPO_OWNER=""
REPO_PRIVATE="${GAU_PRIVATE:-0}"
SLEEP_SECONDS="${GAU_SLEEP:-3}"

# Parse the flags every script shares. Unknown flags are handed back
# through the REST array so each script can parse its own.
REST=()
parse_common_flags() {
  REST=()
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --dry-run)   DRY_RUN=1 ;;
      -y|--yes)    ASSUME_YES=1 ;;
      --repo)      REPO_NAME="${2:?--repo needs a value}"; shift ;;
      --repo=*)    REPO_NAME="${1#*=}" ;;
      --private)   REPO_PRIVATE=1 ;;
      --sleep)     SLEEP_SECONDS="${2:?--sleep needs a value}"; shift ;;
      --sleep=*)   SLEEP_SECONDS="${1#*=}" ;;
      -h|--help)   usage; exit 0 ;;
      *)           REST+=("$1") ;;
    esac
    shift
  done
  # --repo accepts NAME or OWNER/NAME. The owner must be you: GAU only ever
  # writes to repositories of the signed-in account.
  if [[ "$REPO_NAME" == */* ]]; then
    REPO_OWNER="${REPO_NAME%%/*}"; REPO_NAME="${REPO_NAME#*/}"
    [[ "$REPO_OWNER" =~ ^[A-Za-z0-9-]+$ ]] || die "invalid repository owner: $REPO_OWNER"
  fi
  [[ "$REPO_NAME" =~ ^[A-Za-z0-9._-]+$ ]] || die "invalid repository name: $REPO_NAME"
  [[ "$SLEEP_SECONDS" =~ ^[0-9]+$ ]] || die "--sleep must be a whole number of seconds"
}

common_flags_help() {
  cat <<'EOF'
Common flags:
  --repo REPO     your target repository, NAME or OWNER/NAME (default: my-achievements;
                  created if it does not exist)
  --private       create the target as private if missing (public counts more reliably)
  --sleep N       seconds to wait between write calls (default: 3)
  --dry-run       print every GitHub call instead of making it
  -y, --yes       do not ask for confirmation
  -h, --help      show this help
EOF
}

# ---------- prerequisites ---------------------------------------------------

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "'$1' is required but not installed. $2"
}

require_gh() {
  require_cmd gh "Install the GitHub CLI: https://cli.github.com"
  if [[ "$DRY_RUN" != 1 ]]; then
    gh auth status >/dev/null 2>&1 || die "gh is not authenticated. Run: gh auth login"
  fi
  check_owner
}

# Login of the authenticated user (cached).
GAU_LOGIN=""
current_login() {
  if [[ -n "$GAU_LOGIN" ]]; then printf '%s' "$GAU_LOGIN"; return; fi
  if [[ "$DRY_RUN" == 1 ]]; then
    GAU_LOGIN="${GAU_LOGIN_OVERRIDE:-your-login}"
  else
    GAU_LOGIN="$(gh api user --jq .login)" || die "could not read your login from the GitHub API"
  fi
  printf '%s' "$GAU_LOGIN"
}

full_repo() { printf '%s/%s' "$(current_login)" "$REPO_NAME"; }

# Refuse to work on a repository the signed-in account does not own.
check_owner() {
  [[ -z "$REPO_OWNER" ]] && return 0
  local me; me="$(current_login)"
  if [[ "$(lower "$REPO_OWNER")" != "$(lower "$me")" ]]; then
    die "$REPO_OWNER/$REPO_NAME is not yours (you are @$me). GAU only works on your own repositories."
  fi
}

confirm() {
  local prompt="$1"
  if [[ "$ASSUME_YES" == 1 || "$DRY_RUN" == 1 ]]; then return 0; fi
  if [[ ! -t 0 ]]; then
    die "confirmation needed but stdin is not a terminal. Re-run with --yes once you agree: $prompt"
  fi
  local reply
  read -r -p "$prompt [y/N] " reply
  [[ "$reply" =~ ^[Yy]([Ee][Ss])?$ ]] || die "aborted by user"
}

pause() {
  if [[ "$DRY_RUN" == 1 || "$SLEEP_SECONDS" == 0 ]]; then return 0; fi
  sleep "$SLEEP_SECONDS"
}

# ---------- GitHub API ------------------------------------------------------

# api JQ METHOD PATH [gh api field flags...]
# Prints the jq-filtered result. In dry-run mode it prints the call to stderr
# and returns a placeholder so the calling flow can continue.
api() {
  local jq_filter="$1" method="$2" path="$3"; shift 3
  if [[ "$DRY_RUN" == 1 ]]; then
    printf '%s[dry]%s %s /%s %s\n' "$C_DIM" "$C_RESET" "$method" "$path" "$*" >&2
    printf 'dry-run'
    return 0
  fi
  gh api -X "$method" "$path" "$@" --jq "$jq_filter"
}

lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

# base64 without line wrapping on both GNU and BSD.
b64() { printf '%s' "$1" | base64 | tr -d '\n'; }

repo_exists() {
  [[ "$DRY_RUN" == 1 ]] && return 0
  gh api "repos/$(full_repo)" --jq .full_name >/dev/null 2>&1
}

default_branch() {
  if [[ "$DRY_RUN" == 1 ]]; then printf 'main'; return; fi
  gh api "repos/$(full_repo)" --jq .default_branch
}

# Create the target repository if it does not exist yet.
ensure_repo() {
  local repo; repo="$(full_repo)"
  if repo_exists; then
    ok "target repository: https://github.com/$repo"
    seed_if_empty
    return 0
  fi
  local visibility="public"; [[ "$REPO_PRIVATE" == 1 ]] && visibility="private"
  confirm "Create the $visibility repository $repo to run the playbooks in?"
  api .full_name POST user/repos \
    -f name="$REPO_NAME" \
    -f description="Achievements unlocked with GAU — https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-" \
    -F private="$([[ "$REPO_PRIVATE" == 1 ]] && echo true || echo false)" \
    -F auto_init=true \
    -F has_issues=true >/dev/null
  ok "created https://github.com/$repo"
  # A fresh repository can take a moment before its default branch is readable.
  [[ "$DRY_RUN" == 1 ]] || sleep 3
}

# A repository created without a README has no branch to start from: give it
# a first commit on its default branch.
seed_if_empty() {
  [[ "$DRY_RUN" == 1 ]] && return 0
  if gh api "repos/$(full_repo)/commits?per_page=1" --jq 'length' >/dev/null 2>&1; then
    return 0
  fi
  log "$(full_repo) is empty: adding a README so there is a branch to work from"
  api .commit.sha PUT "repos/$(full_repo)/contents/README.md" \
    -f message="Initial commit" \
    -f content="$(b64 "# $REPO_NAME"$'\n\n'"Achievements unlocked with [GAU](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-)."$'\n')" >/dev/null
  sleep 2
}

# SHA of the head commit of a branch.
branch_sha() {
  api .object.sha GET "repos/$(full_repo)/git/ref/heads/$1"
}

create_branch() {
  local name="$1" from_sha="$2"
  api .ref POST "repos/$(full_repo)/git/refs" -f ref="refs/heads/$name" -f sha="$from_sha" >/dev/null
}

delete_branch() {
  if [[ "$DRY_RUN" == 1 ]]; then api . DELETE "repos/$(full_repo)/git/refs/heads/$1" >/dev/null; return 0; fi
  api . DELETE "repos/$(full_repo)/git/refs/heads/$1" >/dev/null 2>&1 || true
}

# put_file BRANCH PATH CONTENT MESSAGE
# Creates or updates one file on a branch with a single commit.
put_file() {
  local branch="$1" path="$2" content="$3" message="$4" sha=""
  if [[ "$DRY_RUN" != 1 ]]; then
    sha="$(gh api "repos/$(full_repo)/contents/$path?ref=$branch" --jq .sha 2>/dev/null || true)"
  fi
  local args=(-f message="$message" -f content="$(b64 "$content")" -f branch="$branch")
  [[ -n "$sha" ]] && args+=(-f sha="$sha")
  api .commit.sha PUT "repos/$(full_repo)/contents/$path" "${args[@]}" >/dev/null
}

# open_pr HEAD BASE TITLE BODY -> prints the PR number
open_pr() {
  api .number POST "repos/$(full_repo)/pulls" -f head="$1" -f base="$2" -f title="$3" -f body="$4"
}

# merge_pr NUMBER METHOD [COMMIT_TITLE] [COMMIT_MESSAGE]
merge_pr() {
  local number="$1" method="$2"
  local args=(-f merge_method="$method")
  [[ -n "${3:-}" ]] && args+=(-f commit_title="$3")
  [[ -n "${4:-}" ]] && args+=(-f commit_message="$4")
  if [[ "$DRY_RUN" == 1 ]]; then
    api .merged PUT "repos/$(full_repo)/pulls/$number/merge" "${args[@]}" >/dev/null
    return 0
  fi
  # GitHub needs a moment to compute mergeability on a new PR: retry briefly.
  local attempt
  for attempt in 1 2 3 4 5; do
    if api .merged PUT "repos/$(full_repo)/pulls/$number/merge" "${args[@]}" >/dev/null 2>&1; then
      return 0
    fi
    sleep $((attempt * 2))
  done
  die "could not merge PR #$number in $(full_repo). Is a branch protection rule requiring reviews?"
}

# Short unique suffix for branch and file names.
stamp() { date -u +%Y%m%d-%H%M%S; }

# Record what was done, so the agent and the user can see progress later.
record_run() {
  local achievement="$1" detail="$2"
  local file="${GAU_STATE_FILE:-$HOME/.gau/runs.log}"
  [[ "$DRY_RUN" == 1 ]] && return 0
  mkdir -p "$(dirname "$file")"
  printf '%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "$(full_repo)" "$achievement" "$detail" >>"$file"
}

# pr_cycle ACHIEVEMENT TITLE [REVIEWER] [TRAILER]
# One full pull-request cycle in the target repository: branch -> commit -> PR -> merge.
#   REVIEWER  login to request a review from before merging (YOLO). Optional.
#   TRAILER   extra commit trailer lines, e.g. "Co-authored-by: ..." Optional.
# Prints the merged PR number.
pr_cycle() {
  local achievement="$1" title="$2" reviewer="${3:-}" trailer="${4:-}"
  local base sha branch file number message

  base="$(default_branch)"
  sha="$(branch_sha "$base")"
  branch="gau/${achievement}-$(stamp)-$RANDOM"
  file="$GAU_MARKER_DIR/${achievement}.md"

  create_branch "$branch" "$sha"

  message="$title"
  [[ -n "$trailer" ]] && message="$message"$'\n\n'"$trailer"
  put_file "$branch" "$file" \
    "# ${achievement}"$'\n\n'"Last run: $(date -u +%FT%TZ) on branch \`$branch\`."$'\n'"Generated by GAU v$GAU_VERSION."$'\n' \
    "$message"

  number="$(open_pr "$branch" "$base" "$title" \
    "Automated pull request created by GAU to unlock the **${achievement}** achievement.")"

  if [[ -n "$reviewer" ]]; then
    api .number POST "repos/$(full_repo)/pulls/$number/requested_reviewers" \
      -f "reviewers[]=$reviewer" >/dev/null \
      || warn "could not request a review from @$reviewer (is that account a collaborator on $(full_repo)?)"
  fi

  # Squash keeps the history of the target short; the trailer goes into the
  # squash commit so co-authors are credited on the default branch.
  merge_pr "$number" squash "$title (#$number)" "$trailer"
  delete_branch "$branch"
  printf '%s' "$number"
}

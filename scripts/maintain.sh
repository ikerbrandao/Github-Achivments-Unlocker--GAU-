#!/usr/bin/env bash
# Maintain: find real maintenance work in your repositories and propose each
# fix as its own pull request. Every PR changes something that needed changing,
# so the merged ones are honest Pull Shark progress.
#
#   scripts/maintain.sh scan --all                     # read-only report for every repo you own
#   scripts/maintain.sh scan --repo OWNER/NAME
#   scripts/maintain.sh scan --local PATH              # a local checkout, no network
#   scripts/maintain.sh fix  --all [--max 10] [--merge] [--yes]
#
# Checks:
#   actions     GitHub Actions pinned to an old major version (actions/checkout@v3 ...)
#   dependabot  no .github/dependabot.yml although the repo has dependencies
#   readme      no README at the root
#   license     no LICENSE at the root (fixed only with --license SPDX-ID)

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

CHECKS_ALL="actions dependabot readme license"
BRANCH_PREFIX="gau-maintain"

usage() {
  cat <<EOF
Maintain — real maintenance pull requests across your repositories.

Usage:
  scripts/maintain.sh scan (--all | --repo OWNER/NAME | --local PATH) [--only CHECKS]
  scripts/maintain.sh fix  (--all | --repo OWNER/NAME) [options]

Options:
  --only LIST      comma-separated checks: actions,dependabot,readme,license (default: all)
  --max N          pull requests to open in this run (default 10)
  --merge          merge each PR once its checks pass (default: leave open for review)
  --wait SECONDS   how long to wait for checks before leaving a PR open (default 300)
  --license ID     SPDX id to add where a license is missing, e.g. mit, apache-2.0
                   (without it, missing licenses are only reported)

Each finding gets its own branch ($BRANCH_PREFIX/...), so running fix again
never opens the same PR twice.

$(common_flags_help)
EOF
}

sub="${1:-}"; [[ $# -gt 0 ]] && shift
case "$sub" in
  scan|fix) ;;
  ""|-h|--help|help) usage; exit 0 ;;
  *) usage >&2; die "unknown subcommand: $sub" ;;
esac

repo_given=0
for a in "$@"; do [[ "$a" == --repo || "$a" == --repo=* ]] && repo_given=1; done
parse_common_flags "$@"
all=0; local_path=""; only="$CHECKS_ALL"; max=10; merge=0; wait_s=300; license=""
set -- "${REST[@]+"${REST[@]}"}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)     all=1 ;;
    --local)   local_path="${2:?--local needs a path}"; shift ;;
    --only)    only="$(printf '%s' "${2:?--only needs a list}" | tr ',' ' ')"; shift ;;
    --max)     max="${2:?}"; shift ;;
    --merge)   merge=1 ;;
    --wait)    wait_s="${2:?}"; shift ;;
    --license) license="$(lower "${2:?}")"; shift ;;
    *)         die "unknown argument: $1" ;;
  esac
  shift
done
for c in $only; do [[ " $CHECKS_ALL " == *" $c "* ]] || die "unknown check: $c"; done
[[ "$max" =~ ^[0-9]+$ && "$max" -ge 1 && "$max" -le 50 ]] || die "--max must be between 1 and 50"
[[ "$wait_s" =~ ^[0-9]+$ ]] || die "--wait must be a number of seconds"
[[ -z "$license" || "$license" =~ ^[a-z0-9.-]+$ ]] || die "invalid license id: $license"
if [[ -n "$local_path" ]]; then
  [[ -d "$local_path" ]] || die "no such folder: $local_path"
  [[ "$sub" == scan || "$DRY_RUN" == 1 ]] || die "fix reads from GitHub; --local only works with scan or --dry-run"
fi
(( all + repo_given + (${#local_path} > 0 ? 1 : 0) >= 1 )) || die "say what to maintain: --all, --repo OWNER/NAME or --local PATH"

# ---------- reading files: from GitHub or from a local folder ---------------

SRC_REPO=""; SRC_REF=""

src_ls() { # names in a directory, one per line ("" = root)
  if [[ -n "$local_path" ]]; then
    [[ -d "$local_path/$1" ]] && ls -A "$local_path/$1" 2>/dev/null
    return 0
  fi
  gh api "repos/$SRC_REPO/contents/$1?ref=$SRC_REF" --jq '.[].name' 2>/dev/null || true
}

src_cat() {
  if [[ -n "$local_path" ]]; then cat "$local_path/$1"; return; fi
  gh api -H "Accept: application/vnd.github.raw" "repos/$SRC_REPO/contents/$1?ref=$SRC_REF"
}

# Latest major version of an official action, cached for the run.
CACHE_DIR="$(mktemp -d)"; trap 'rm -rf "$CACHE_DIR"' EXIT
latest_major() {
  local name="$1" f="$CACHE_DIR/latest-$1" v=""
  if [[ -f "$f" ]]; then cat "$f"; return; fi
  # Tests and offline runs: GAU_ACTIONS_LATEST="checkout=5 setup-node=5"
  local pair
  for pair in ${GAU_ACTIONS_LATEST:-}; do [[ "${pair%%=*}" == "$name" ]] && v="${pair#*=}"; done
  if [[ -z "$v" ]] && command -v gh >/dev/null 2>&1; then
    v="$(gh api "repos/actions/$name/releases/latest" --jq .tag_name 2>/dev/null | sed -nE 's/^v([0-9]+).*/\1/p' || true)"
  fi
  printf '%s' "$v" | tee "$f"
}

# ---------- checks ----------------------------------------------------------
# Each prints findings: CHECK<TAB>KEY<TAB>SUMMARY<TAB>DATA

check_actions() {
  local files f name major latest
  files="$(src_ls .github/workflows | grep -E '\.ya?ml$' || true)"
  [[ -n "$files" ]] || return 0
  local tmp="$CACHE_DIR/uses"; : >"$tmp"
  for f in $files; do
    src_cat ".github/workflows/$f" 2>/dev/null \
      | sed -nE "s#^[[:space:]-]*uses:[[:space:]]*[\"']?actions/([A-Za-z0-9_.-]+)(/[A-Za-z0-9_./-]+)?@v([0-9]+)[\"']?[[:space:]]*(\#.*)?\$#\1 \3 $f#p" >>"$tmp"
  done
  # shellcheck disable=SC2013 # action names never contain spaces
  for name in $(awk '{print $1}' "$tmp" | sort -u); do
    latest="$(latest_major "$name")"
    [[ "$latest" =~ ^[0-9]+$ ]] || continue
    local old_files="" olds=""
    while read -r n major f; do
      [[ "$n" == "$name" ]] || continue
      if (( major < latest )); then
        [[ " $old_files " == *" $f "* ]] || old_files="$old_files $f"
        [[ " $olds " == *" v$major "* ]] || olds="$olds v$major"
      fi
    done <"$tmp"
    [[ -n "$old_files" ]] || continue
    printf 'actions\t%s\tactions/%s%s -> v%s\t%s|%s\n' "$name" "$name" "$olds" "$latest" "$latest" "${old_files# }"
  done
}

detect_ecosystems() { # from root file names
  local root="$1" eco=""
  has() { printf '%s\n' "$root" | grep -xE "$1" >/dev/null; }
  has 'package\.json'                                  && eco="$eco npm"
  has 'requirements.*\.txt|pyproject\.toml|setup\.py|Pipfile' && eco="$eco pip"
  has 'go\.mod'                                        && eco="$eco gomod"
  has 'Cargo\.toml'                                    && eco="$eco cargo"
  has 'Gemfile'                                        && eco="$eco bundler"
  has 'composer\.json'                                 && eco="$eco composer"
  has 'pom\.xml'                                       && eco="$eco maven"
  has 'build\.gradle(\.kts)?'                          && eco="$eco gradle"
  has 'Dockerfile'                                     && eco="$eco docker"
  has '\.github'                                       && eco="$eco github-actions"
  printf '%s' "${eco# }"
}

check_dependabot() {
  local root eco
  root="$(src_ls "")"
  if src_ls .github | grep -xE 'dependabot\.ya?ml' >/dev/null; then return 0; fi
  eco="$(detect_ecosystems "$root")"
  [[ -n "$eco" ]] || return 0
  printf 'dependabot\tconfig\tadd Dependabot for: %s\t%s\n' "$eco" "$eco"
}

check_readme() {
  if src_ls "" | grep -iE '^readme(\.[a-z]+)?$' >/dev/null; then return 0; fi
  printf 'readme\tadd\tadd a README\t-\n'
}

check_license() {
  if src_ls "" | grep -iE '^(licen[cs]e|copying)(\.[a-z]+)?$' >/dev/null; then return 0; fi
  if [[ -n "$license" ]]; then
    printf 'license\t%s\tadd a %s license\t%s\n' "$license" "$license" "$license"
  else
    printf 'license\tmissing\tno license (pass --license ID to add one)\t-\n'
  fi
}

scan_one() { # prints findings for the current SRC_* repo
  local c
  for c in $only; do "check_$c"; done
}

# ---------- fixes -----------------------------------------------------------

dependabot_yaml() {
  local eco="$1" e
  printf 'version: 2\nupdates:\n'
  for e in $eco; do
    printf '  - package-ecosystem: "%s"\n    directory: "/"\n    schedule:\n      interval: "weekly"\n' "$e"
  done
}

# Writes the files of one fix onto BRANCH. Prints the PR title, then the body.
apply_fix() {
  local check="$1" key="$2" summary="$3" data="$4" branch="$5"
  case "$check" in
    actions)
      local latest="${data%%|*}" files="${data#*|}" f content
      for f in $files; do
        content="$(src_cat ".github/workflows/$f")"
        content="$(printf '%s\n' "$content" | sed -E "s#(actions/$key(/[A-Za-z0-9_./-]+)?@v)[0-9]+([\"' ]|\$)#\1$latest\3#g")"
        put_file "$branch" ".github/workflows/$f" "$content"$'\n' "ci: bump actions/$key to v$latest"
      done
      printf 'ci: bump actions/%s to v%s\n' "$key" "$latest"
      # shellcheck disable=SC2016 # backticks are Markdown
      printf 'Updates `actions/%s` to its current major version (v%s) in: %s.\n\nOlder majors run on deprecated Node.js runtimes and stop receiving fixes. Check the [release notes](https://github.com/actions/%s/releases) for breaking changes before merging; CI on this PR runs the new version.\n' \
        "$key" "$latest" "$files" "$key" ;;
    dependabot)
      put_file "$branch" ".github/dependabot.yml" "$(dependabot_yaml "$data")"$'\n' "chore: add Dependabot configuration"
      printf 'chore: add Dependabot configuration\n'
      # shellcheck disable=SC2016 # backticks are Markdown
      printf 'Adds `.github/dependabot.yml` with weekly version updates for: %s.\n\nDependabot will open pull requests when dependencies have new releases, including security fixes.\n' "$data" ;;
    readme)
      local desc=""
      [[ -z "$local_path" && "$DRY_RUN" != 1 ]] && desc="$(gh api "repos/$SRC_REPO" --jq '.description // ""')"
      put_file "$branch" "README.md" "# ${SRC_REPO#*/}"$'\n'"${desc:+$'\n'$desc$'\n'}" "docs: add README"
      printf 'docs: add README\n'
      printf 'Adds a README with the project name%s, so the repository page explains what it is. Expand it with install and usage instructions.\n' "${desc:+ and description}" ;;
    license)
      local body year holder
      year="$(date -u +%Y)"; holder="$(current_login)"
      if [[ "$DRY_RUN" == 1 ]]; then body="License text for $data [year] [fullname]"
      else
        body="$(gh api "licenses/$data" --jq .body)" || die "unknown license id: $data"
        holder="$(gh api user --jq '.name // .login')"
      fi
      body="${body//\[year\]/$year}"; body="${body//\[yyyy\]/$year}"
      body="${body//\[fullname\]/$holder}"; body="${body//\[name of copyright owner\]/$holder}"
      put_file "$branch" "LICENSE" "$body"$'\n' "docs: add $data license"
      printf 'docs: add %s license\n' "$data"
      printf 'Adds a LICENSE file (%s). Without a license, nobody else may legally use, copy or modify the code.\n' "$data" ;;
  esac
}

# Wait for check runs on SHA; succeed only if none failed.
checks_green() {
  local sha="$1" deadline=$(( $(date +%s) + wait_s )) out
  [[ "$DRY_RUN" == 1 ]] && return 0
  while :; do
    out="$(gh api "repos/$SRC_REPO/commits/$sha/check-runs" --jq '[.check_runs[] | .status + ":" + (.conclusion // "")] | join(" ")' 2>/dev/null || echo "")"
    if [[ "$out" == *":failure"* || "$out" == *":cancelled"* || "$out" == *":timed_out"* ]]; then return 1; fi
    if [[ "$out" != *"queued"* && "$out" != *"in_progress"* ]]; then return 0; fi
    (( $(date +%s) >= deadline )) && return 1
    sleep 15
  done
}

# ---------- main ------------------------------------------------------------

targets=()
if [[ -n "$local_path" && "$sub" == scan && $repo_given == 0 ]]; then
  targets=("local")
elif [[ $all == 1 ]]; then
  require_gh
  if [[ "$DRY_RUN" == 1 ]]; then targets=("$(current_login)/example")
  else
    while IFS= read -r r; do targets+=("$r"); done < <(
      gh api "user/repos?affiliation=owner&per_page=100" --paginate \
        --jq '.[] | select(.fork | not) | select(.archived | not) | select(.size > 0) | .full_name')
  fi
else
  require_gh
  targets=("$(full_repo)")
fi
[[ ${#targets[@]} -gt 0 ]] || die "no repositories to look at"

step "Maintenance $sub: ${#targets[@]} repositor$([[ ${#targets[@]} -eq 1 ]] && echo y || echo ies)"
opened=0; found=0
for target in "${targets[@]}"; do
  SRC_REPO="$target"
  if [[ -n "$local_path" ]]; then SRC_REF="local"
  elif [[ "$DRY_RUN" == 1 ]]; then SRC_REF="main"
  else SRC_REF="$(gh api "repos/$target" --jq .default_branch)"
  fi
  findings="$(scan_one)"
  [[ -n "$findings" ]] || { ok "$target: nothing to do"; continue; }

  while IFS=$'\t' read -r check key summary data; do
    found=$((found + 1))
    if [[ "$sub" == scan || ( "$check" == license && "$key" == missing ) ]]; then
      printf '  %-28s %-11s %s\n' "$target" "$check" "$summary"
      continue
    fi
    if (( opened >= max )); then warn "--max $max reached; run again later for the rest"; break 2; fi

    # Point the shared helpers at this repository.
    REPO_OWNER="${target%%/*}"; REPO_NAME="${target#*/}"; GAU_LOGIN="$REPO_OWNER"
    branch="$BRANCH_PREFIX/$check-$(printf '%s' "$key" | tr -c 'A-Za-z0-9._-' '-')"
    if [[ "$DRY_RUN" != 1 ]] && gh api "repos/$target/git/ref/heads/$branch" >/dev/null 2>&1; then
      log "$target: $summary — already proposed on $branch"
      continue
    fi
    confirm "Open a pull request in $target: $summary?"
    create_branch "$branch" "$(branch_sha "$SRC_REF")"
    { read -r title; body="$(cat)"; } < <(apply_fix "$check" "$key" "$summary" "$data" "$branch")
    [[ -n "$title" ]] || die "$target: could not prepare the fix for: $summary"
    number="$(open_pr "$branch" "$SRC_REF" "$title" "$body")"
    opened=$((opened + 1))
    ok "$target: opened PR #$number — $title"
    record_run maintain "$target#$number $check"
    if [[ $merge == 1 ]]; then
      head_sha="$(branch_sha "$branch")"
      if checks_green "$head_sha"; then
        merge_pr "$number" squash "$title (#$number)" && delete_branch "$branch" && ok "$target: merged PR #$number"
      else
        warn "$target: PR #$number left open (checks failed or still running)"
      fi
    fi
    pause
  done <<<"$findings"
done

if [[ "$sub" == scan ]]; then
  if [[ $all == 1 ]]; then next="--all"; elif [[ -n "$local_path" ]]; then next="--repo OWNER/NAME"; else next="--repo $(full_repo)"; fi
  log "$found finding(s). Open one pull request per finding with: scripts/gau.sh maintain fix $next"
else
  log "$opened pull request(s) opened. Merged PRs count toward Pull Shark."
fi

#!/usr/bin/env bash
# Lists the achievements shown on a public GitHub profile.
# GitHub has no API for achievements, so this reads the public profile page.
# Best effort: if GitHub changes its HTML, open the URL it prints instead.
#
#   scripts/check.sh [LOGIN]

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() {
  cat <<EOF
Check — lists the achievements visible on a GitHub profile.

Usage: scripts/check.sh [LOGIN] [--json]

  LOGIN   defaults to the account gh is signed in to
  --json  print a JSON array instead of a table
EOF
}

parse_common_flags "$@"
json=0; login=""
for arg in "${REST[@]+"${REST[@]}"}"; do
  case "$arg" in
    --json) json=1 ;;
    -*)     die "unknown argument: $arg" ;;
    *)      login="${arg#@}" ;;
  esac
done
require_cmd curl "Install curl to read profile pages."
if [[ -z "$login" ]]; then
  require_gh
  login="$(current_login)"
fi
[[ "$login" =~ ^[A-Za-z0-9-]+$ ]] || die "invalid login: $login"

url="https://github.com/$login?tab=achievements"
html="$(curl -fsSL -A "gau-check/$GAU_VERSION" "$url")" || die "could not read $url"

# Each badge is an <img alt="Achievement: NAME" ...>; a tier label "x2".."x4"
# follows it when the badge has more than one tier.
rows=()
while IFS= read -r line; do rows+=("$line"); done < <(
  printf '%s' "$html" | tr '\n' ' ' \
    | grep -oE 'alt="Achievement: [^"]+"|achievement-tier-label[^>]*>[^<]*x[0-9]+' \
    | sed -E 's/^alt="Achievement: ([^"]+)"$/A\t\1/; s/^achievement-tier-label.*>[^<]*(x[0-9]+)$/T\t\1/' \
    | awk -F'\t' '
        $1=="A" { if (name != "") print name "\t" tier; name=$2; tier="x1"; next }
        $1=="T" { tier=$2 }
        END     { if (name != "") print name "\t" tier }' \
    | awk -F'\t' '{ t = substr($2, 2) + 0; if (t > best[$1]) best[$1] = t }
        END { for (n in best) print n "\tx" best[n] }' \
    | sort
)

if [[ $json == 1 ]]; then
  printf '['
  sep=""
  for row in ${rows[@]+"${rows[@]}"}; do
    IFS=$'\t' read -r name tier <<<"$row"
    printf '%s{"name":"%s","tier":"%s"}' "$sep" "$name" "$tier"
    sep=","
  done
  printf ']\n'
  exit 0
fi

step "Achievements of @$login"
if [[ ${#rows[@]} -eq 0 ]]; then
  warn "none found. They may be hidden, still processing, or GitHub changed its page."
  log "Look yourself: $url"
  exit 0
fi
for row in "${rows[@]}"; do
  IFS=$'\t' read -r name tier <<<"$row"
  printf '  %s🏆%s %-22s %s\n' "$C_GREEN" "$C_RESET" "$name" "$tier"
done
log "Source: $url"

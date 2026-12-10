#!/usr/bin/env bash
# Single entry point for every GAU playbook.
#
#   scripts/gau.sh <command> [flags]
#   scripts/gau.sh starter [flags]   # Quickdraw + YOLO + Pull Shark (base tiers)

set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<'EOF'
GAU — GitHub Achievements Unlocker

Usage: scripts/gau.sh <command> [flags]

Commands:
  setup                 check tools and login, create the target repo if missing
  preflight             read-only checks (tools, auth, target repo)
  quickdraw             close an issue within 5 minutes        -> Quickdraw
  yolo                  merge a PR without review              -> YOLO
  pull-shark            merge N pull requests (--count)        -> Pull Shark
  pair-extraordinaire   merge co-authored PRs (--coauthor)     -> Pair Extraordinaire
  starter               quickdraw + yolo + pull-shark, base tiers
  campaign <sub>        spread everything over days: init | next | status | cron
  check [LOGIN]         list achievements on a profile
  progress [LOGIN]      counts and next tier (Pull Shark, Starstruck, Galaxy Brain)
  install-workflow      install the skill that turns your real work into PRs
  maintain <scan|fix>   real maintenance PRs across your repositories

Run 'scripts/gau.sh <command> --help' for the flags of each command.
EOF
}

cmd="${1:-}"; [[ $# -gt 0 ]] && shift
case "$cmd" in
  setup|preflight|quickdraw|yolo|pull-shark|pair-extraordinaire|check|campaign|progress|install-workflow|maintain)
    exec "$here/$cmd.sh" "$@" ;;
  starter)
    "$here/preflight.sh" "$@"
    "$here/quickdraw.sh" "$@"
    "$here/yolo.sh" "$@"
    "$here/pull-shark.sh" --count 2 "$@"
    printf '\nStarter pack done. Check in a few hours: scripts/gau.sh check\n' >&2 ;;
  ""|-h|--help|help)
    usage ;;
  *)
    usage >&2; exit 2 ;;
esac

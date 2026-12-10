#!/usr/bin/env bash
# Offline smoke tests: every playbook in --dry-run, plus argument validation.
# No network and no GitHub token needed.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

pass=0; fail=0
expect() { # expect <0|nonzero> <description> <command...>
  local want="$1" desc="$2"; shift 2
  local out code
  out="$("$@" 2>&1)"; code=$?
  if { [[ "$want" == 0 && $code -eq 0 ]] || [[ "$want" != 0 && $code -ne 0 ]]; }; then
    printf '  ok    %s\n' "$desc"; pass=$((pass + 1))
  else
    printf '  FAIL  %s (exit %s)\n%s\n' "$desc" "$code" "$out"; fail=$((fail + 1))
  fi
}
contains() { # contains <description> <needle> <command...>
  local desc="$1" needle="$2"; shift 2
  if "$@" 2>&1 | grep -F -- "$needle" >/dev/null; then
    printf '  ok    %s\n' "$desc"; pass=$((pass + 1))
  else
    printf '  FAIL  %s (missing: %s)\n' "$desc" "$needle"; fail=$((fail + 1))
  fi
}

g=scripts/gau.sh
echo "dry-run playbooks"
expect 0 "help"                          $g --help
expect 0 "quickdraw"                     $g quickdraw --dry-run
expect 0 "yolo"                          $g yolo --dry-run
expect 0 "yolo with reviewer"            $g yolo --reviewer @someone --dry-run
expect 0 "pull-shark default"            $g pull-shark --dry-run
expect 0 "pull-shark 16"                 $g pull-shark --count 16 --dry-run
expect 0 "pair by login"                 $g pair-extraordinaire --coauthor octocat --dry-run
expect 0 "pair by email"                 $g pair-extraordinaire --coauthor "Ana <ana@example.com>" --dry-run
expect 0 "starter"                       $g starter --dry-run
expect 0 "preflight"                     $g preflight --dry-run

echo "what the calls look like"
contains "quickdraw closes the issue"    "state=closed"                 $g quickdraw --dry-run
contains "yolo merges"                   "/merge -f merge_method=squash" $g yolo --dry-run
contains "yolo requests the reviewer"    "reviewers[]=someone"          $g yolo --reviewer someone --dry-run
contains "pair adds a noreply trailer"   "+octocat@users.noreply.github.com" $g pair-extraordinaire --coauthor octocat --dry-run
contains "custom repo name"              "/repos/your-login/my-sandbox/" $g quickdraw --repo my-sandbox --dry-run

echo "guard rails"
expect 1 "unknown command"               $g nope
expect 1 "unknown flag"                  $g quickdraw --bogus --dry-run
expect 1 "pull-shark over cap"           $g pull-shark --count 17 --dry-run
expect 1 "pull-shark zero"               $g pull-shark --count 0 --dry-run
expect 1 "pair over cap"                 $g pair-extraordinaire --coauthor octocat --count 11 --dry-run
expect 1 "pair without co-author"        $g pair-extraordinaire --dry-run
expect 1 "pair with yourself"            env GAU_LOGIN_OVERRIDE=octocat $g pair-extraordinaire --coauthor octocat --dry-run
expect 1 "bad repo name"                 $g quickdraw --repo "a/b" --dry-run
expect 1 "bad reviewer login"            $g yolo --reviewer "bad login" --dry-run

echo "catalog"
expect 0 "achievements.json is valid"    jq -e '.achievements | length > 0' data/achievements.json
expect 0 "every script in the catalog exists" \
  bash -c 'jq -r ".achievements[].script // empty" data/achievements.json | xargs -I{} test -x {}'
expect 0 "every playbook in the catalog exists" \
  bash -c 'jq -r ".achievements[].playbook" data/achievements.json | sort -u | xargs -I{} test -f {}'

printf '\n%s passed, %s failed\n' "$pass" "$fail"
[[ $fail -eq 0 ]]

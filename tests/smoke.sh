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

echo "setup"
expect 0 "setup (dry-run)"               $g setup --dry-run
contains "setup default repo"            "your-login/my-achievements"   $g setup --dry-run
fake="$(mktemp -d)"
printf '#!/bin/sh\nexit 1\n' >"$fake/gh"; chmod +x "$fake/gh"
expect_code() { # expect_code <code> <description> <command...>
  local want="$1" desc="$2"; shift 2
  "$@" >/dev/null 2>&1; local code=$?
  if [[ $code -eq $want ]]; then printf '  ok    %s\n' "$desc"; pass=$((pass + 1))
  else printf '  FAIL  %s (exit %s, wanted %s)\n' "$desc" "$code" "$want"; fail=$((fail + 1)); fi
}
expect_code 3 "setup: gh not signed in -> 3" env PATH="$fake:$PATH" scripts/setup.sh
expect_code 3 "setup --check checks login even with --dry-run" env PATH="$fake:$PATH" scripts/setup.sh --check --dry-run
mkdir -p "$fake/nogh"
for c in bash dirname cat tr sed grep awk date git; do ln -s "$(command -v "$c")" "$fake/nogh/$c"; done
expect_code 2 "setup: gh missing -> 2"       env PATH="$fake/nogh" "$(command -v bash)" scripts/setup.sh
expect_code 2 "setup --check: gh missing -> 2" env PATH="$fake/nogh" "$(command -v bash)" scripts/setup.sh --check
rm -rf "$fake"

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

echo "target repository and campaign"
expect 0 "OWNER/NAME target"             $g quickdraw --repo your-login/my-repo --dry-run
expect 1 "someone else's repo refused"   $g quickdraw --repo someone/their-repo --dry-run
expect 0 "campaign init"                 $g campaign init --repo my-repo --days 7 --dry-run
expect 0 "campaign init with pair"       $g campaign init --repo my-repo --pair 4 --coauthor friend --dry-run
expect 0 "campaign next"                 $g campaign next --repo my-repo --dry-run
expect 0 "campaign status"               $g campaign status --repo my-repo --dry-run
expect 0 "campaign cron"                 $g campaign cron --repo my-repo --dry-run
contains "campaign writes the plan"      ".gau/campaign.conf"           $g campaign init --repo my-repo --dry-run
contains "day 1 share of 16 over 7 days" "3 due today"                  $g campaign next --repo my-repo --dry-run
expect 1 "campaign over cap"             $g campaign init --pull-shark 17 --dry-run
expect 1 "campaign pair needs coauthor"  $g campaign init --pair 2 --dry-run
expect 1 "campaign too long"             $g campaign init --days 31 --dry-run
expect 1 "campaign unknown subcommand"   $g campaign launch --dry-run

echo "progress and workflow skill"
expect 0 "progress"                      $g progress octocat --dry-run
contains "progress shows next tier"      "next: Silver"                 $g progress octocat --dry-run
tmp="$(mktemp -d)"; printf '# rules\n' >"$tmp/AGENTS.md"
expect 0 "install into a project"        $g install-workflow --project "$tmp" --yes
expect 0 "skill copied"                  test -f "$tmp/.claude/skills/achievement-driven-workflow/SKILL.md"
expect 0 "tutorials copied"              test -f "$tmp/.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md"
expect 0 "reinstall is idempotent"       $g install-workflow --project "$tmp" --yes
expect 0 "AGENTS.md section added once"  bash -c "[ \$(grep -c '<!-- gau:achievement-driven-workflow -->' '$tmp/AGENTS.md') -eq 1 ]"
expect 0 "global install (dry-run)"      env HOME="$tmp/home" $g install-workflow --dry-run
expect 1 "install into missing folder"   $g install-workflow --project "$tmp/nope" --yes
rm -rf "$tmp"

echo "maintain"
fx=tests/fixtures/maintain-repo
export GAU_ACTIONS_LATEST="checkout=5 setup-node=5 cache=4 upload-artifact=5"
expect 0 "maintain scan (local)"         $g maintain scan --local "$fx"
contains "finds old checkout (v3 and v2)" "actions/checkout v3 v2 -> v5" $g maintain scan --local "$fx"
contains "finds old sub-action"          "actions/cache v3 -> v4"       $g maintain scan --local "$fx"
contains "ignores full semver pins"      "6 finding(s)"                 $g maintain scan --local "$fx"
contains "finds ecosystems"              "npm docker github-actions"    $g maintain scan --local "$fx"
contains "fix bumps quoted uses"         "release.yaml"                 $g maintain fix --local "$fx" --repo your-login/demo --dry-run
contains "license only when asked"       "license-mit"                  $g maintain fix --local "$fx" --repo your-login/demo --license mit --dry-run
contains "respects --max"                "--max 2 reached"              $g maintain fix --local "$fx" --repo your-login/demo --max 2 --dry-run
expect 0 "only one check"                $g maintain scan --local "$fx" --only readme
expect 1 "unknown check"                 $g maintain scan --local "$fx" --only stars
expect 1 "needs a target"                $g maintain scan
expect 1 "fix --local needs dry-run"     $g maintain fix --local "$fx" --repo your-login/demo --yes
expect 1 "maintain someone else's repo"  $g maintain fix --repo someone/else --dry-run
unset GAU_ACTIONS_LATEST

echo "skills"
for skill in .claude/skills/*/SKILL.md; do
  expect 0 "frontmatter: $skill"         bash -c "head -1 '$skill' | grep -qx -- '---' && grep -q '^name: ' '$skill' && grep -q '^description: ' '$skill'"
done
# shellcheck disable=SC2016 # expanded by the inner bash
expect 0 "tutorial links resolve" bash -c '
  cd .claude/skills/achievement-driven-workflow &&
  grep -oE "\(tutorials/[a-z-]+\.md\)" SKILL.md | tr -d "()" | sort -u | while read -r f; do test -f "$f" || { echo "missing $f"; exit 1; }; done'

echo "catalog"
expect 0 "achievements.json is valid"    jq -e '.achievements | length > 0' data/achievements.json
expect 0 "every script in the catalog exists" \
  bash -c 'jq -r ".achievements[].script // empty" data/achievements.json | xargs -I{} test -x {}'
expect 0 "every playbook in the catalog exists" \
  bash -c 'jq -r ".achievements[].playbook" data/achievements.json | sort -u | xargs -I{} test -f {}'

expect 0 "every tutorial in the catalog exists" \
  bash -c 'jq -r ".achievements[].tutorial // empty" data/achievements.json | sort -u | xargs -I{} test -f {}'

printf '\n%s passed, %s failed\n' "$pass" "$fail"
[[ $fail -eq 0 ]]

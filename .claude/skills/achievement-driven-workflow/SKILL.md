---
name: achievement-driven-workflow
description: While developing the user's own software project, ship every real change through GitHub the way healthy open source projects do — one branch and one pull request per logical change, issues for bugs and ideas, co-author trailers when someone paired, upstream fixes when a dependency is broken, Discussions for questions — so GitHub achievements (Pull Shark, YOLO, Quickdraw, Pair Extraordinaire, Galaxy Brain, Starstruck) grow toward their highest tiers from genuine work. Use whenever you are about to commit, push or finish a task in a project hosted on GitHub where this skill is installed, and when the user asks how to level up their achievements for real.
---

# Achievement-driven workflow

The user wants their GitHub achievements to grow **from real work on their own
projects**. Your job: while you code with them, deliver each real change the
way a careful open source maintainer would. The badges are a side effect of
good practice, never the goal of a change.

> Higher tiers (Pull Shark 128 / 1024, Pair Extraordinaire 24 / 48, Starstruck,
> Galaxy Brain) take weeks or months of this. That is the point: they become
> true statements about the user's work.

## Before the first change of a session

1. Check the project is on GitHub and `gh` works:
   ```bash
   gh repo view --json nameWithOwner,defaultBranchRef,hasDiscussionsEnabled,stargazerCount
   ```
   No remote yet? Offer to publish it: `gh repo create <name> --public --source . --push`
   (ask first; public repos count most reliably).
2. Note the default branch. Never commit straight to it from now on.
3. Optional, once per session: show progress with
   `~/.gau/repo/scripts/gau.sh progress` (if GAU is cloned there).

## The loop: one logical change → one pull request

For every task the user gives you:

1. **Issue (when it adds value).** Bugs, ideas and anything you will not do
   right now become issues: `gh issue create --title ... --body ...`.
   Reference it from the PR with `Fixes #N`.
2. **Branch** from an up-to-date default branch:
   ```bash
   git switch <default> && git pull --ff-only && git switch -c <type>/<short-topic>
   ```
   Types: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `ci`, `perf`.
3. **Commit** with clear, conventional messages (`feat: add CSV export`).
   If a person paired on it, add their trailer — see
   [tutorials/pair-with-a-friend.md](tutorials/pair-with-a-friend.md).
4. **Pull request**:
   ```bash
   git push -u origin HEAD
   gh pr create --fill --base <default>      # or --title/--body with a real summary
   ```
   The body says what changed, why, and how it was tested.
5. **Merge** once checks pass and the user agrees:
   ```bash
   gh pr merge --squash --delete-branch
   ```
   In a solo project, merging your own PR without a review is normal — that
   is how **YOLO** happens. When someone else is a collaborator, ask for their
   review on anything non-trivial instead.
6. Back to the default branch, pull, next task.

### How to size pull requests

Split work the way a reviewer would want it, not to inflate a count.

| Good: separate PRs | Bad: artificial PRs |
|---|---|
| a feature, and later its docs page | one PR per file of the same feature |
| a bug fix with its regression test | a PR that only bumps a timestamp |
| a dependency update | splitting one rename across ten PRs |
| a refactor that prepares a feature, then the feature | reverting and re-applying the same change |

Rule of thumb: if you can describe it in one sentence and it is useful on its
own, it is one PR. Never open empty, cosmetic-only or duplicate PRs to raise a
count, and never batch-generate PRs.

### Stacked pull requests for bigger work

A feature that takes more than ~300 changed lines becomes a short stack of
PRs, each one building and passing tests on its own. This is how many large
engineering teams work: small changes get better reviews and are easy to revert.

1. Plan the steps with the user, e.g. *data model → API → UI → docs*.
2. Branch step 1 from the default branch, open its PR, merge it.
3. Branch step 2 from the updated default branch, and so on.
   (If the user wants to keep going before a merge, base step 2's branch and PR
   on step 1's branch; GitHub retargets it to the default branch when step 1 merges.)

The stack is the same work split where a reviewer would split it, so it also
counts as several merged PRs.

### AI co-authorship

When you write code in a commit, keep the co-author trailer your tool adds
(Claude Code: `Co-Authored-By: Claude <noreply@anthropic.com>`); do not strip
it. It is accurate, and community reports say such pairings can count toward
**Pair Extraordinaire** (not guaranteed). Never add an AI trailer to commits
the AI did not write. Details: [tutorials/pair-with-ai.md](tutorials/pair-with-ai.md).

### Issues and Quickdraw

When you notice a problem, file it. If the user then decides it is a
duplicate, out of scope or already fixed, close it right away with a reason
(`gh issue close N --reason "not planned" --comment "Duplicate of #M"`).
Closing within five minutes of opening is **Quickdraw** — let it happen
naturally; do not open issues just to close them.

## Beyond the project: the multipliers

Bring these up when the moment is right, not every turn.

| When | Suggest | Achievements | Guide |
|---|---|---|---|
| a dependency has a bug or a docs mistake you just worked around | fix it upstream: fork, PR, link it from a code comment | Pull Shark | [tutorials/contribute-to-bigger-projects.md](tutorials/contribute-to-bigger-projects.md) |
| the user worked with someone (call, pairing, their idea or code) | add a `Co-authored-by:` trailer for that person — with their OK | Pair Extraordinaire | [tutorials/pair-with-a-friend.md](tutorials/pair-with-a-friend.md) |
| users ask questions in issues | enable Discussions with a Q&A category and answer there | Galaxy Brain | [tutorials/answer-questions.md](tutorials/answer-questions.md) |
| the project works and does something useful | README, demo GIF, topics, a release, a launch post | Starstruck | [tutorials/grow-stars.md](tutorials/grow-stars.md) |
| start of a session, or once a week | run `~/.gau/repo/scripts/gau.sh maintain scan --all` and offer to open the fixes (`maintain fix`) | Pull Shark | `scripts/maintain.sh` in GAU |
| the user has a Copilot plan with the coding agent | assign well-scoped issues to Copilot and review its PRs | Pair Extraordinaire | [tutorials/pair-with-ai.md](tutorials/pair-with-ai.md) |
| the project depends on a maintainer who accepts sponsors | sponsoring them, even US$1 | Public Sponsor | [tutorials/sponsor-someone.md](tutorials/sponsor-someone.md) |

## Rules

- Every PR, issue and commit must be a real, useful change to the project.
- Ask before creating public things (repos, issues, PRs on other people's
  projects, Discussions posts). Never post answers, reviews or comments on
  someone else's project without the user reading them first.
- Co-author trailers only for real people who really contributed **and**
  agreed. Never for a made-up identity.
- Never create extra accounts, trade stars or ask anyone to star or accept
  answers in exchange for anything.
- Respect each upstream project's CONTRIBUTING rules, CLA/DCO and code of conduct.
- If the user asks you to skip the PR flow for a change, do as they say.

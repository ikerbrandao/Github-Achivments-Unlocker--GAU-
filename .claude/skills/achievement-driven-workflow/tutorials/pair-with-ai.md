# Pair with an AI agent: Pair Extraordinaire from work you already do

<img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-bronze.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-silver.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-gold.png" width="48">

If you code with an AI agent, many of your commits already have two authors.
GitHub records that with a `Co-authored-by:` trailer, and a merged pull request
with co-authored commits is what **Pair Extraordinaire** counts (tiers
**1 · 10 · 24 · 48**).

> **Status: reported, not guaranteed.** GitHub does not document whether AI
> co-authors count. Community members report that some pairings with Claude
> and PRs from Copilot's coding agent did count, and that many PRs with the
> same co-author did not always raise the tier
> ([discussion](https://github.com/orgs/community/discussions/214885)).
> Treat this as a bonus on real work, and keep pairing with people too
> ([pair-with-a-friend.md](pair-with-a-friend.md)).

The rule GAU follows: the trailer must be **true**. Add it only when the agent
really wrote part of the change. Never add an AI trailer to commits it did not
touch.

---

## Route 1: your agent commits, you open the PR (Claude Code and similar)

This route can also raise **Pull Shark**, because you are the PR author.

1. **Keep attribution on.** Claude Code adds this trailer to the commits it
   creates, unless you turned attribution off in its settings:
   ```text
   Co-Authored-By: Claude <noreply@anthropic.com>
   ```
   Other agents have similar options. Keep the one your tool uses; don't edit it.
2. **Let the agent commit on a branch**, then open and merge a PR as usual
   (the achievement-driven-workflow skill does this for you):
   ```bash
   gh pr create --fill
   gh pr merge --squash --delete-branch
   ```
3. **Check the trailer survived the merge.** Open the merged commit on GitHub;
   with squash merges, make sure the `Co-authored-by` lines are still in the
   message box before confirming.

## Route 2: the agent opens the PR, you are the co-author (Copilot coding agent)

GitHub's Copilot coding agent works on an issue you assign to it and opens a
pull request. Its commits list **you** as co-author, which is the shape Pair
Extraordinaire looks for. This route does **not** raise Pull Shark: Copilot is
the PR author.

Requirements: a Copilot plan that includes the coding agent, enabled for the
repository.

1. Write a real issue with a clear task and acceptance criteria.
2. Assign it to **Copilot** (issue page, *Assignees*).
3. Review the pull request it opens. Ask for changes in review comments if needed.
4. Merge it when it is right.

Good tasks for this route: tests for untested code, small bug fixes with a
reproduction, docs for an existing feature, dependency upgrades with a failing
build to fix.

---

## Which route when

| You want | Use |
|---|---|
| Pull Shark and Pair Extraordinaire from the same work | Route 1 |
| to delegate whole issues while you do something else | Route 2 |
| something that is guaranteed to count | a human co-author: [pair-with-a-friend.md](pair-with-a-friend.md) |

## Don't

- Add an AI co-author trailer to commits the AI did not write.
- Generate throwaway PRs to collect trailers. They are inauthentic activity,
  and repeated identical pairings reportedly stop counting anyway.

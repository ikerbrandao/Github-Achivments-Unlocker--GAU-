# 🧑‍🤝‍🧑 Pair with a friend — Pair Extraordinaire, YOLO and more

<img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-bronze.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-silver.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pair-extraordinaire-gold.png" width="48">

**Pair Extraordinaire** is earned when a pull request that has *co-authored
commits* is merged. Tiers: **1 · 10 · 24 · 48** merged pull requests. Both the
author and the co-author are normally credited, so a friend doubles the value
of every session: you each level up on each other's projects.

What you need: one friend with a GitHub account who **agrees** to work with
you, and about an hour a week.

---

## Part 1 — One-time setup (10 minutes, both of you)

### 1.1 Make each other collaborators

On each repository you will pair on:

1. **Settings → Collaborators → Add people** → type your friend's username → **Add**.
   From the terminal:
   ```bash
   gh api -X PUT repos/YOUR_LOGIN/YOUR_REPO/collaborators/FRIEND_LOGIN -f permission=push
   ```
2. Your friend accepts the invitation: e-mail, or **github.com/notifications**, or
   directly at `https://github.com/YOUR_LOGIN/YOUR_REPO/invitations`.

### 1.2 Get each other's co-author line

A co-author is identified by an e-mail **linked to their GitHub account**. The
safest is GitHub's no-reply address, which every account has:

```bash
gh api users/FRIEND_LOGIN --jq '"Co-authored-by: \(.name // .login) <\(.id)+\(.login)@users.noreply.github.com>"'
```

Example output:

```text
Co-authored-by: Ana Silva <12345678+anasilva@users.noreply.github.com>
```

Save it. Your friend does the same for you. (A personal e-mail also works, but
only if it is listed under the friend's **Settings → Emails**.)

### 1.3 Pick how you will pair

| Tool | How |
|---|---|
| **VS Code Live Share** | Extension "Live Share" → *Share* → send the link; both edit the same files |
| **JetBrains Code With Me** | *Tools → Code With Me* → start session → send link |
| **Screen share** (Meet, Discord, Zoom) | one drives, one navigates; switch every 25 minutes |
| **Async** | one opens a PR, the other adds commits or suggestions (Part 3) |

---

## Part 2 — A pairing session that produces co-authored PRs

Plan 2–3 small, real tasks per session (a bug, a test, a small feature).

### 2.1 Start a branch

```bash
git switch main && git pull --ff-only
git switch -c feat/csv-export
```

### 2.2 Commit with the trailer

The trailer goes at the **end** of the message, after **one blank line**,
spelled exactly `Co-authored-by:`. One line per co-author.

```bash
git commit -m "feat: add CSV export" -m "" -m "Co-authored-by: Ana Silva <12345678+anasilva@users.noreply.github.com>"
```

Or open the editor with `git commit` and write:

```text
feat: add CSV export

Exports the current table to CSV with a header row.

Co-authored-by: Ana Silva <12345678+anasilva@users.noreply.github.com>
```

With an AI agent: tell it *"Ana paired with me on this; add her co-author
trailer"* and give it the line from 1.2.

### 2.3 Open the PR and merge

```bash
git push -u origin HEAD
gh pr create --fill
gh pr merge --squash --delete-branch
```

When squash-merging, GitHub keeps the trailers. In the web UI, check that the
`Co-authored-by:` lines are still in the commit message box before clicking
**Confirm squash and merge**.

### 2.4 Check it worked

Open the merged commit on GitHub: it shows **two avatars** and "*you* and
*Ana* committed". If it shows only one, see Troubleshooting.

### 2.5 Swap

Next task, your friend drives on **their** repository and adds **your** trailer.

---

## Part 3 — Async ways to co-author (no call needed)

### 3.1 "Commit suggestion" in a review

1. You open a PR.
2. Your friend reviews it in **Files changed**, selects lines, clicks the
   **± (Suggest changes)** button and writes the improved code.
3. You click **Commit suggestion** (or **Add suggestion to batch**).
4. GitHub creates the commit with your friend as co-author. Merge the PR.

This is the most natural way: it is simply code review.

### 3.2 Pushing to each other's PR branch

Your friend opens a PR; you push a commit to the same branch (as a
collaborator, or because they ticked **Allow edits by maintainers** on a fork).
When the PR is **squash-merged**, GitHub adds a `Co-authored-by:` line for every
other author of the PR's commits.

---

## Part 4 — Reaching the tiers

| Tier | Merged co-authored PRs | Realistic pace |
|---|---|---|
| Base | 1 | first session |
| 🥉 Bronze | 10 | ~1 month at 2–3 PRs a week |
| 🥈 Silver | 24 | ~3 months |
| 🥇 Gold | 48 | ~5–6 months, or a group of 3–4 friends rotating pairs |

A small study group or a team side-project gets there fastest: everyone pairs
with everyone, everyone is credited.

---

## Part 5 — YOLO with a friend

YOLO is "merged a pull request without a code review". Some accounts only get
it when a review had been **requested** first:

1. Your friend is a collaborator (Part 1.1).
2. Open a small PR and request their review:
   ```bash
   gh pr create --fill --reviewer FRIEND_LOGIN
   ```
3. Merge it before they review (agree on this first — e.g. a typo fix):
   ```bash
   gh pr merge --squash --delete-branch
   ```

GAU automates this too: `scripts/gau.sh yolo --repo YOU/REPO --reviewer FRIEND_LOGIN`.

---

## Troubleshooting

| Symptom | Cause / fix |
|---|---|
| Commit shows one avatar | the e-mail is not linked to the friend's account → use the no-reply line from 1.2 |
| Trailer ignored | missing blank line before it, a typo (`Co-Authored-By` works, `Coauthored-by` does not), or extra spaces before it |
| Trailer lost after merge | the squash message was edited in the web UI → keep the lines when merging |
| PR closed, not merged | only **merged** PRs count |
| Badge not showing after a day | achievements must be enabled in **Settings → Public profile**; counts update asynchronously |
| Private repository | counts may only appear if "Include private contributions" is on; public is safest |

## Etiquette

- Only add someone who really contributed and agreed. Their profile shows it.
- Never invent a co-author or use a second account of your own.
- Pair on real work: their name will be on it forever.

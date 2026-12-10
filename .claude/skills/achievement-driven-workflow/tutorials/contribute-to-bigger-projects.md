# 🦈 Contribute to bigger projects — Pull Shark Silver and Gold

<img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pull-shark.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pull-shark-bronze.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pull-shark-silver.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/pull-shark-gold.png" width="48">

**Pull Shark** counts every pull request of yours that gets **merged —
anywhere on GitHub**. Tiers: **2 · 16 · 128 · 1024**. Your own projects get you
far (see the workflow skill); contributions to other projects get you the rest,
and they are worth more than the badge: maintainers, recruiters and your future
self can see them.

It also feeds **Pair Extraordinaire** (maintainers often co-author through
suggestions) and **Galaxy Brain** (projects with Discussions).

---

## Part 1 — Find a project and an issue (30 minutes)

Best candidates, in order:

1. **Tools you already use.** You know the pain points, you can test the fix.
2. **Your project's dependencies.** Look at `package.json`, `requirements.txt`,
   `go.mod`, `Cargo.toml`… When you hit a bug or a confusing doc while coding,
   that is your contribution.
3. **Beginner-friendly lists.**

```bash
# Open "good first issue" issues in your language, most recently updated first
gh search issues --label "good first issue" --state open --language python --sort updated --limit 30

# Same, "help wanted"
gh search issues --label "help wanted" --state open --language typescript --sort updated --limit 30

# Docs issues in popular repositories
gh search issues "docs in:title" --label documentation --state open --sort reactions --limit 30
```

Websites: [goodfirstissue.dev](https://goodfirstissue.dev) ·
[up-for-grabs.net](https://up-for-grabs.net) ·
[firsttimersonly.com](https://www.firsttimersonly.com) ·
[github.com/topics/hacktoberfest](https://github.com/topics/hacktoberfest).

### Is this project a good bet?

| ✅ Green flags | 🚩 Red flags |
|---|---|
| PRs merged in the last weeks | last merge a year ago |
| `CONTRIBUTING.md` exists | dozens of open PRs with no answer |
| maintainers answer issues | "we don't accept outside PRs" |
| CI runs on PRs | issue already assigned or has an open PR |

---

## Part 2 — Claim the issue

Comment on the issue before working (some projects assign issues):

> Hi! I'd like to work on this. My plan: *one or two sentences*. Does that
> sound right?

Wait for a 👍 on bigger changes. Typos and docs fixes usually don't need it.

---

## Part 3 — Fork, branch, change

```bash
gh repo fork OWNER/PROJECT --clone      # creates YOUR_LOGIN/PROJECT and clones it
cd PROJECT
git remote -v                           # origin = your fork, upstream = the project
git switch -c fix/short-description
```

Read `CONTRIBUTING.md` and follow it exactly: code style, test command,
commit format, changelog entries.

- **DCO** ("Signed-off-by" required): commit with `git commit -s`.
- **CLA**: a bot comments on your PR with a link; sign once.

Make the change, run the project's tests and linters locally, commit:

```bash
git add -A
git commit -m "fix: handle empty input in parser"     # add -s if DCO is required
```

Keep your branch up to date with upstream:

```bash
git fetch upstream
git rebase upstream/main          # or the project's default branch
```

---

## Part 4 — Open the pull request

```bash
git push -u origin HEAD
gh pr create --repo OWNER/PROJECT --fill --web     # opens the browser to finish the description
```

A description maintainers love:

```markdown
Fixes #123

## What
Handle empty input in `parse()` instead of throwing.

## Why
`parse("")` crashes the CLI (steps in #123).

## How tested
- Added `test_parse_empty`
- `npm test` passes locally
```

If there is a PR template, fill every section.

---

## Part 5 — Get it merged

- **Answer reviews within a day or two**, politely, and push fixes to the same branch.
- Reviewer left a **suggestion**? Click **Commit suggestion**: it is co-authored
  with the reviewer, which counts toward **Pair Extraordinaire** for both of you.
- CI red? Open the failing check, reproduce locally, fix.
- No answer after a week? One friendly ping: "*Gentle ping — happy to change
  anything.*" Then move on to another issue; don't spam.

Only **merged** PRs count — closed or still-open ones don't.

---

## Part 6 — Make it a habit

| Habit | PRs per month |
|---|---|
| every bug you hit in a dependency → an upstream issue or PR | 1–3 |
| one "good first issue" every weekend | 4 |
| docs/typo fixes as you read docs | 2–5 |
| your own projects via the workflow skill | 10–40 |

At ~25 merged PRs a month you reach **Silver (128)** in about five months.
**Gold (1024)** is a multi-year mark of an active open source contributor —
that is exactly what it is meant to show.

## Contributions that are almost always welcome

- Fixing broken links, typos and outdated examples in docs
- Adding a missing test for a reported bug
- Reproducing a bug report and posting a minimal reproduction
- Translations, when the project has an i18n process
- Updating a deprecated API usage the project's CI warns about

## Don't

- Mass "fix typo" PRs across many repositories, AI-generated PRs you did not
  read, or PRs that only reformat code: maintainers flag them as spam.
- Splitting one change into many PRs to raise the count.

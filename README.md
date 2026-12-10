<div align="center">

# 🏆 GAU — GitHub Achievements Unlocker

**Let your AI agent unlock GitHub profile achievements for you — safely, transparently, one playbook at a time.**

[![CI](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml/badge.svg)](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![Version](https://img.shields.io/badge/version-0.1.0-informational)
![Achievements](https://img.shields.io/badge/automated-4%20achievements-brightgreen)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-ff69b4.svg)](CONTRIBUTING.md)

**English** · [Português (Brasil)](README.pt-BR.md)

</div>

---

GAU is an **agent skill** plus a set of small, tested **Bash playbooks**. You
paste one prompt into an AI coding agent (Claude Code, Codex, Cursor, Gemini
CLI…), and it runs the sequence of GitHub actions that ends in an achievement —
in a sandbox repository **you own**, through the official GitHub CLI.

```mermaid
flowchart LR
    A[💬 Your prompt] --> B[🤖 AI agent]
    B -->|reads| C[📜 SKILL.md]
    C --> D[⚙️ scripts/gau.sh]
    D -->|gh api| E[(🧪 your-login/gau-playground)]
    E --> F[🏆 Achievement on your profile]
```

## 🏅 Achievements

> **Legend:** 🟢 automated by GAU · 🟡 guided (the agent helps, you act) · 🔒 not earnable today

### ✅ Unlocked by GAU

| | Achievement | How it's earned | Tiers (base · 🥉 · 🥈 · 🥇) | GAU | Playbook |
|---|---|---|---|---|---|
| ⚡ | **Quickdraw** | Close an issue or PR within 5 minutes of opening it | single | 🟢 | [quickdraw.md](achievements/quickdraw.md) |
| 🤠 | **YOLO** | Merge a pull request without a code review | single | 🟢 | [yolo.md](achievements/yolo.md) |
| 🦈 | **Pull Shark** | Get pull requests merged | 2 · 16 · 128 · 1024 | 🟢 up to 🥉 | [pull-shark.md](achievements/pull-shark.md) |
| 🧑‍🤝‍🧑 | **Pair Extraordinaire** | Co-author a merged pull request | 1 · 10 · 24 · 48 | 🟢 up to 🥉 ¹ | [pair-extraordinaire.md](achievements/pair-extraordinaire.md) |

¹ needs a real collaborator who agrees to be credited.

### 🧭 Guided

| | Achievement | How it's earned | Tiers | GAU | Playbook |
|---|---|---|---|---|---|
| 🧠 | **Galaxy Brain** | Answers accepted in GitHub Discussions | 2 · 8 · 16 · 32 | 🟡 | [galaxy-brain.md](achievements/galaxy-brain.md) |
| ⭐ | **Starstruck** | A repository of yours gets stars | 16 · 128 · 512 · 4096 | 🟡 | [starstruck.md](achievements/starstruck.md) |
| 💖 | **Public Sponsor** | Sponsor someone through GitHub Sponsors | single | 🟡 | [public-sponsor.md](achievements/public-sponsor.md) |

### 🔒 Retired, experimental and secret

| | Achievement | Status |
|---|---|---|
| ❤️ | **Heart On Your Sleeve** | 🧪 experimental, disabled (briefly re-enabled by mistake in March 2026) |
| 🧙 | **Open Sourcerer** | 🧪 experimental, disabled (same incident) |
| ✨ | **Finishing Touch** | 🏢 only for people improving GitHub's own UI |
| 🧊 | **Arctic Code Vault Contributor** | ⛔ retired (2020 Archive Program) |
| 🚁 | **Mars 2020 Contributor** | ⛔ retired (Ingenuity mission) |
| 🛰️ | **Proxima Pioneer / Staffshipper / Staffuser** | 🏢 GitHub staff only |

Details and profile *highlights* (PRO, Developer Program Member, …) in
[retired-and-secret.md](achievements/retired-and-secret.md). Machine-readable
catalog: [`data/achievements.json`](data/achievements.json).

## 🚀 Quick start

### 1. Prerequisites

- [GitHub CLI](https://cli.github.com) (`gh`), `git`, `bash` and `curl` (macOS, Linux or WSL)
- An AI agent that can run shell commands — or just your terminal
- Achievements visible on your profile: **Settings → Public profile → ✅ Show Achievements on my profile**

### 2. Install

```bash
git clone https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-.git gau
```

```bash
cd gau
```

```bash
gh auth login --scopes repo
```

```bash
scripts/gau.sh preflight
```

### 3. Open your agent in the `gau` folder and paste a prompt

<details open>
<summary><b>🎁 Starter pack — Quickdraw + YOLO + Pull Shark</b></summary>

```text
Use the github-achievements skill in this repository (.claude/skills/github-achievements/SKILL.md).
Run the preflight, then unlock the starter pack on my account: Quickdraw, YOLO
and the base tier of Pull Shark, using my sandbox repository "gau-playground".
Show me the plan and wait for my "yes" before writing anything.
At the end, check my profile and give me a table with what was unlocked.
```
</details>

<details>
<summary><b>🎯 One achievement</b></summary>

```text
Use the github-achievements skill to unlock Quickdraw on my GitHub account.
Do a --dry-run first and show me what will happen.
```
</details>

<details>
<summary><b>🧑‍🤝‍🧑 Pair Extraordinaire with a friend</b></summary>

```text
Use the github-achievements skill to unlock Pair Extraordinaire.
My co-author is @FRIEND_LOGIN and they agreed to be credited.
```
</details>

<details>
<summary><b>🦈 Pull Shark Bronze (16 merged PRs)</b></summary>

```text
Use the github-achievements skill. Check how many merged pull requests I already
have, then run Pull Shark up to the Bronze tier (16) in gau-playground, with
5 seconds between pull requests.
```
</details>

<details>
<summary><b>🧠 Galaxy Brain (guided)</b></summary>

```text
Use the github-achievements skill to help me earn Galaxy Brain. I know
TypeScript and React. Find 5 unanswered questions in GitHub Discussions Q&A
that I could answer, and draft answers for me to review. Do not post anything.
```
</details>

<details>
<summary><b>📊 Check my progress</b></summary>

```text
Use the github-achievements skill to check which achievements my profile shows
and tell me which ones I can still unlock with GAU.
```
</details>

> **No skill support in your agent?** Start the prompt with
> *"Read `.claude/skills/github-achievements/SKILL.md` and follow it."* —
> [`AGENTS.md`](AGENTS.md) already points agents like Codex and Cursor there.

### Want the skill everywhere?

```bash
mkdir -p ~/.claude/skills && cp -r .claude/skills/github-achievements ~/.claude/skills/
```

The skill clones GAU into `~/.gau/repo` by itself when it is not run from this folder.

## 🖥️ Without an AI agent

Every playbook is a plain script. Add `--dry-run` to see each GitHub call without making it.

```bash
scripts/gau.sh starter                                  # Quickdraw + YOLO + Pull Shark base
scripts/gau.sh quickdraw
scripts/gau.sh yolo [--reviewer FRIEND_LOGIN]
scripts/gau.sh pull-shark --count 16
scripts/gau.sh pair-extraordinaire --coauthor FRIEND_LOGIN
scripts/gau.sh check [LOGIN]                            # list achievements on a profile
```

| Flag | Meaning |
|---|---|
| `--repo NAME` | sandbox repository (default `gau-playground`, created if missing) |
| `--private` | create the sandbox as private (public counts more reliably) |
| `--sleep N` | seconds between write calls (default 3) |
| `--dry-run` | print every API call instead of making it |
| `-y, --yes` | skip the confirmation prompt |

## 🛡️ Safety first

GAU is built to keep your account in good standing:

- ✅ Acts **only** in a repository you own; never touches other people's projects.
- ✅ Uses your existing `gh` login; tokens are never printed or stored by GAU.
- ✅ Caps automation (Pull Shark 16, Pair Extraordinaire 10) and waits between writes.
- ✅ Asks before creating anything; `--dry-run` everywhere.
- ❌ No fake or second accounts (GitHub allows one free personal account per person).
- ❌ No star trading, no bought stars, no auto-posted answers, no payments.

Higher tiers are meant to come from real work. GAU gets you the first badges
and then shows you how to earn the rest for real. See GitHub's
[Acceptable Use Policies](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies).

## 📁 Project structure

```text
.
├── .claude/skills/github-achievements/SKILL.md   # the agent skill (start here)
├── AGENTS.md                                     # pointer for other AI agents
├── achievements/                                 # one playbook per achievement
├── data/achievements.json                        # machine-readable catalog
├── scripts/
│   ├── gau.sh                                    # entry point
│   ├── preflight.sh  check.sh                    # read-only
│   ├── quickdraw.sh  yolo.sh  pull-shark.sh  pair-extraordinaire.sh
│   └── lib.sh                                    # shared helpers (gh api REST)
└── tests/smoke.sh                                # offline dry-run tests
```

## ❓ FAQ

<details>
<summary><b>I ran a playbook but the badge isn't there.</b></summary>

Achievements are computed asynchronously: usually minutes, sometimes a few
hours. Check that achievements are visible in your profile settings and that
the sandbox is public. For YOLO, run again with `--reviewer` and a friend who
is a collaborator.
</details>

<details>
<summary><b>Is this allowed?</b></summary>

Opening and merging pull requests and closing issues in your own repository is
normal GitHub usage. Mass-generating activity, spamming others, fake accounts
or star trading are not — which is why GAU doesn't do any of that.
</details>

<details>
<summary><b>Can I delete the sandbox afterwards?</b></summary>

Yes, but keep it until the badges show up. Badges already earned are generally
kept, but GitHub doesn't document this, so keeping the repository is the safest choice.
</details>

<details>
<summary><b>Does it work on GitHub Enterprise?</b></summary>

Achievements are a github.com feature. GAU targets github.com only.
</details>

## 🗺️ Roadmap

- [x] Quickdraw, YOLO, Pull Shark, Pair Extraordinaire playbooks
- [x] Guided Galaxy Brain, Starstruck, Public Sponsor
- [x] Retired/secret badge catalog
- [ ] Progress dashboard (current tier → next tier) in `check`
- [ ] Auto-detect when experimental badges come back
- [ ] More README translations

## 🤝 Contributing

Found a new badge, a changed threshold or a better recipe?
[Open an issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
or read [CONTRIBUTING.md](CONTRIBUTING.md). If GAU helped you, a ⭐ helps others find it.

## 📚 Sources

GitHub publishes no official list of achievements. GAU's catalog is cross-checked against:

- [Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements) — the reference community list
- [GitHub Community — achievements incident, 2026-03-27](https://github.com/orgs/community/discussions/190842)
- [GitHub Community — How to get YOLO](https://github.com/orgs/community/discussions/19146)
- [GitHub Community — Getting Pair Extraordinaire](https://github.com/orgs/community/discussions/157912)
- [githubcity.blog — GitHub Achievements Guide](https://githubcity.blog/github-achievements/)
- [gh-achievements.vercel.app — All GitHub Achievements](https://gh-achievements.vercel.app/achievements/)

## 📄 License

[MIT](LICENSE). GAU is a community project and is not affiliated with or endorsed by GitHub.

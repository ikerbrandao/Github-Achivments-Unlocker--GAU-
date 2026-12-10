<div align="center">

<img src="assets/badges/pull-shark-animated.gif" alt="Pull Shark" width="160">

# 🏆 GAU — GitHub Achievements Unlocker 🏆

**Create a repository, paste one prompt, and let your AI agent unlock GitHub achievements for you —<br>spread over a week, in plain sight, on your own account.**

[![CI](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml/badge.svg)](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![Version](https://img.shields.io/badge/version-0.3.0-informational)
![Automated](https://img.shields.io/badge/automated-4%20achievements-brightgreen)
![Works with](https://img.shields.io/badge/works%20with-Claude%20Code%20·%20Codex%20·%20Cursor%20·%20Gemini%20CLI-8A2BE2)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-ff69b4.svg)](CONTRIBUTING.md)

**English** · [Português (Brasil)](README.pt-BR.md)

<img src="assets/badges/quickdraw.png" width="56"> <img src="assets/badges/yolo.png" width="56"> <img src="assets/badges/pull-shark-bronze.png" width="56"> <img src="assets/badges/pair-extraordinaire-bronze.png" width="56"> <img src="assets/badges/galaxy-brain.png" width="56"> <img src="assets/badges/starstruck.png" width="56"> <img src="assets/badges/public-sponsor.png" width="56">

</div>

<br>

## ⚙️ How it works

<div align="center">

| 1️⃣ You create a repository | 2️⃣ You paste a prompt | 3️⃣ Your agent does the rest |
| :-: | :-: | :-: |
| A new, empty repo on your account,<br>e.g. `you/my-achievements` | Copy one of the prompts below into<br>Claude Code, Codex, Cursor, Gemini CLI… | It uses **this** repo as its toolkit and<br>works **in yours**, a little every day |

</div>

```mermaid
flowchart LR
    U[👤 you] -->|creates| T[(📦 you/my-achievements)]
    U -->|pastes prompt| A[🤖 AI agent]
    A -->|clones toolkit| G[🏆 GAU<br/>SKILL.md + scripts]
    G -->|gh api, a share per day| T
    T --> P[🎖️ achievements on your profile]
```

GAU never touches its own repository or anyone else's: every issue and pull
request lands in the repository **you** created, and each one says plainly that
GAU made it.

<br>

## 🎖️ Achievement list

> Displaying achievements is optional: **Settings → Public profile → ✅ Show Achievements on my profile**.

### ✅ Unlocked by GAU

| Badge | Achievement | How to get it | Tiers | GAU |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/quickdraw.png" alt="Quickdraw" width="72"> | **Quickdraw** | Close an issue or a pull request within 5 minutes of opening it | <table><tr><th>Single tier</th></tr><tr><td align="center"><img src="assets/badges/quickdraw.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟢 Automated |
| <img src="assets/badges/yolo.png" alt="YOLO" width="72"> | **YOLO** | Merge a pull request without a code review | <table><tr><th>Single tier</th></tr><tr><td align="center"><img src="assets/badges/yolo.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟢 Automated |
| <img src="assets/badges/pull-shark.png" alt="Pull Shark" width="72"> | **Pull Shark** | Get pull requests merged | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/pull-shark.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-bronze.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-silver.png" width="48"></td><td align="center"><img src="assets/badges/pull-shark-gold.png" width="48"></td></tr><tr><td align="center">2</td><td align="center">16</td><td align="center">128</td><td align="center">1024</td></tr></table> | 🟢 up to 🥉 Bronze<br>🛠️ 🥈🥇 via <a href=".claude/skills/achievement-driven-workflow/SKILL.md">workflow skill</a><br>+ <a href=".claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md">open source guide</a> |
| <img src="assets/badges/pair-extraordinaire.png" alt="Pair Extraordinaire" width="72"> | **Pair Extraordinaire** | Co-author a merged pull request (with a friend who agreed) | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/pair-extraordinaire.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-bronze.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-silver.png" width="48"></td><td align="center"><img src="assets/badges/pair-extraordinaire-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">10</td><td align="center">24</td><td align="center">48</td></tr></table> | 🟢 up to 🥉 Bronze<br>👥 🥈🥇 <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md">with a friend</a> |

### 🧭 Guided — the agent helps, you act

| Badge | Achievement | How to get it | Tiers | GAU |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="72"> | **Galaxy Brain** | Answers accepted in GitHub Discussions | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/galaxy-brain.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-bronze.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-silver.png" width="48"></td><td align="center"><img src="assets/badges/galaxy-brain-gold.png" width="48"></td></tr><tr><td align="center">2</td><td align="center">8</td><td align="center">16</td><td align="center">32</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/answer-questions.md">Tutorial</a> |
| <img src="assets/badges/starstruck.png" alt="Starstruck" width="72"> | **Starstruck** | A repository of yours gets stars | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/starstruck.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-bronze.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-silver.png" width="48"></td><td align="center"><img src="assets/badges/starstruck-gold.png" width="48"></td></tr><tr><td align="center">16</td><td align="center">128</td><td align="center">512</td><td align="center">4096</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/grow-stars.md">Tutorial</a> |
| <img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="72"> | **Public Sponsor** | Sponsor someone through GitHub Sponsors | <table><tr><th>Single tier</th></tr><tr><td align="center"><img src="assets/badges/public-sponsor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | 🟡 <a href=".claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md">Tutorial</a> |

### 🔒 Not earnable today

| Badge | Achievement | How to get it | Tiers | Status |
| :-: | :-: | :-: | :-: | :-: |
| <img src="assets/badges/heart-on-your-sleeve.png" alt="Heart On Your Sleeve" width="72"> | **Heart On Your Sleeve** | React to something with ❤️ | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/heart-on-your-sleeve.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-bronze.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-silver.png" width="48"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">16</td><td align="center">128</td><td align="center">?</td></tr></table> | 🧪 Experimental, disabled |
| <img src="assets/badges/open-sourcerer.png" alt="Open Sourcerer" width="72"> | **Open Sourcerer** | PRs merged in several public repositories | <table><tr><th>Default</th><th>🥉 Bronze</th><th>🥈 Silver</th><th>🥇 Gold</th></tr><tr><td align="center"><img src="assets/badges/open-sourcerer.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-bronze.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-silver.png" width="48"></td><td align="center"><img src="assets/badges/open-sourcerer-gold.png" width="48"></td></tr><tr><td align="center">1</td><td align="center">8</td><td align="center">16</td><td align="center">64</td></tr></table> | 🧪 Experimental, disabled |
| <img src="assets/badges/arctic-code-vault-contributor.png" alt="Arctic Code Vault Contributor" width="72"> | **Arctic Code Vault Contributor** | Code in the 2020 GitHub Archive Program | <table><tr><th>Single tier</th></tr><tr><td align="center"><img src="assets/badges/arctic-code-vault-contributor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | ⛔ Retired |
| <img src="assets/badges/mars-2020-contributor.png" alt="Mars 2020 Contributor" width="72"> | **Mars 2020 Contributor** | Code used by the Ingenuity helicopter | <table><tr><th>Single tier</th></tr><tr><td align="center"><img src="assets/badges/mars-2020-contributor.png" width="48"></td></tr><tr><td align="center">1</td></tr></table> | ⛔ Retired |

Also hidden or internal: **Finishing Touch** (PRs improving GitHub's own UI) and
**Proxima Pioneer / Staffshipper / Staffuser** (GitHub staff only). Details and
profile *highlights* (PRO, Developer Program Member, …) in
[retired-and-secret.md](achievements/retired-and-secret.md) · machine-readable
catalog in [`data/achievements.json`](data/achievements.json).

<br>

## 🚀 Quick start

### 1. Prerequisites

- [GitHub CLI](https://cli.github.com) (`gh`), `git`, `bash`, `curl` — macOS, Linux or WSL
- Signed in with the `repo` scope:

```bash
gh auth login --scopes repo
```

### 2. Create your target repository

Go to **[github.com/new](https://github.com/new)** → name it (e.g. `my-achievements`)
→ **Public** → ✅ *Add a README file* → **Create repository**.

### 3. Paste a prompt into your agent

Replace `YOUR_LOGIN/my-achievements` with your repository. Any folder works: the
agent clones GAU to `~/.gau/repo` by itself.

<details open>
<summary><b>📅 Full campaign over 7 days (recommended)</b></summary>

```text
Use GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) as your toolkit:
clone it to ~/.gau/repo and follow .claude/skills/github-achievements/SKILL.md.
My target repository is YOUR_LOGIN/my-achievements.
Run the preflight, then set up a 7-day campaign with every achievement GAU automates
(Quickdraw, YOLO, Pull Shark up to Bronze). Show me the plan and wait for my "yes".
Then run today's share, and set up the next days with your scheduler if you have one;
otherwise give me the crontab line.
```
</details>

<details>
<summary><b>🔁 Daily follow-up (if you run the campaign by hand)</b></summary>

```text
Continue my GAU campaign on YOUR_LOGIN/my-achievements (toolkit in ~/.gau/repo):
run "campaign next", then show me "campaign status".
```
</details>

<details>
<summary><b>⚡ Starter pack, right now — Quickdraw + YOLO + Pull Shark</b></summary>

```text
Use GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-): clone it to
~/.gau/repo and follow .claude/skills/github-achievements/SKILL.md.
On my repository YOUR_LOGIN/my-achievements, run the starter pack now:
Quickdraw, YOLO and the base tier of Pull Shark. Dry-run first and wait for my "yes".
```
</details>

<details>
<summary><b>🧑‍🤝‍🧑 Pair Extraordinaire with a friend</b></summary>

```text
Use GAU (toolkit in ~/.gau/repo, skill .claude/skills/github-achievements/SKILL.md).
Add Pair Extraordinaire to my campaign on YOUR_LOGIN/my-achievements, 10 PRs over 7 days.
My co-author is @FRIEND_LOGIN and they agreed to be credited.
```
</details>

<details>
<summary><b>🛠️ Level up while coding your own project</b></summary>

```text
Clone GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) to ~/.gau/repo
and install its achievement-driven-workflow skill into this project
(~/.gau/repo/scripts/gau.sh install-workflow --project .).
From now on, ship every real change we make here as an issue (when useful) and a pull request.
Show me my progress with "gau.sh progress" at the end of the session.
```
</details>

<details>
<summary><b>🧠 Galaxy Brain (guided)</b></summary>

```text
Use GAU's github-achievements skill to help me earn Galaxy Brain. I know TypeScript
and React. Find 5 unanswered questions in GitHub Discussions Q&A that I could answer,
and draft answers for me to review. Do not post anything.
```
</details>

<details>
<summary><b>📊 Check my progress</b></summary>

```text
Use GAU's github-achievements skill: show my campaign status on
YOUR_LOGIN/my-achievements and which achievements my profile already shows.
```
</details>

<br>

## 📅 Campaign mode

A campaign spreads the work over several days instead of one burst. The plan is
saved **in your repository** (`.gau/campaign.conf`), and progress is read back
from its issues and pull requests, so `next` can run from any machine and any
number of times a day — it only does what is still due.

| Day | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| ⚡ Quickdraw | 1 | | | | | | |
| 🤠 YOLO | 1 | | | | | | |
| 🦈 Pull Shark (16) | 3 | 3 | 2 | 2 | 2 | 2 | 2 |

```bash
~/.gau/repo/scripts/gau.sh campaign init   --repo YOUR_LOGIN/my-achievements --days 7
~/.gau/repo/scripts/gau.sh campaign next   --repo YOUR_LOGIN/my-achievements   # once a day
~/.gau/repo/scripts/gau.sh campaign status --repo YOUR_LOGIN/my-achievements
~/.gau/repo/scripts/gau.sh campaign cron   --repo YOUR_LOGIN/my-achievements   # prints a crontab line
```

The daily run can come from your **crontab**, from your **agent's scheduler**,
or from **you** pasting the daily prompt. GAU deliberately does not use GitHub
Actions for this: Actions' terms reserve hosted runners for work related to the
repository's own software project.

<br>

## 🥇 Max out every tier

GAU's scripts get you the first tiers fast. The top tiers are earned from real
work — and GAU ships the tools for that too: a second skill that turns your
everyday coding into pull requests, and step-by-step tutorials for everything
that needs another person.

| Achievement | 🤖 GAU scripts | 🛠️ Workflow skill (your projects) | 👥 With other people | Tutorial |
| --- | :-: | :-: | :-: | :-: |
| ⚡ Quickdraw | ✅ | ✅ naturally | — | [playbook](achievements/quickdraw.md) |
| 🤠 YOLO | ✅ | ✅ naturally | optional reviewer | [pair with a friend](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md#part-5--yolo-with-a-friend) |
| 🦈 Pull Shark | 🥉 16 | 🥈 128 · 🥇 1024 over time | upstream PRs | [contribute to bigger projects](.claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md) |
| 🧑‍🤝‍🧑 Pair Extraordinaire | 🥉 10 | co-author trailers | 🥈 24 · 🥇 48 pairing | [pair with a friend](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md) |
| 🧠 Galaxy Brain | — | Discussions in your project | answers accepted by askers | [answer questions](.claude/skills/achievement-driven-workflow/tutorials/answer-questions.md) |
| ⭐ Starstruck | — | a project worth starring | people who use it | [grow stars](.claude/skills/achievement-driven-workflow/tutorials/grow-stars.md) |
| 💖 Public Sponsor | — | — | you sponsor someone | [sponsor someone](.claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md) |

Why the scripts stop at Bronze: Silver and Gold from empty PRs would be bulk
inauthentic activity under GitHub's
[Acceptable Use Policies](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies) —
the kind that gets accounts flagged. Real PRs count just the same.

### 🛠️ The workflow skill — level up while you code

Install it once; from then on, the agent you code with delivers every real
change the way good open source projects do: an issue when it helps, a branch,
a pull request with a real description, a merge. Pairing gets a co-author
trailer (with consent). When a dependency is broken, it suggests fixing it
upstream.

```bash
~/.gau/repo/scripts/gau.sh install-workflow                         # all projects (Claude Code)
~/.gau/repo/scripts/gau.sh install-workflow --project ~/code/my-app  # one project + AGENTS.md for other agents
~/.gau/repo/scripts/gau.sh progress                                 # counts and next tier
```

```text
Use the achievement-driven-workflow skill while we work on this project:
every change we make today goes through an issue (when useful) and a pull request.
```

<br>

## 🖥️ Without an AI agent

Every playbook is a plain script. Add `--dry-run` to print each GitHub call instead of making it.

```bash
git clone https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-.git ~/.gau/repo
```

```bash
cd ~/.gau/repo
```

```bash
scripts/gau.sh preflight           --repo YOUR_LOGIN/my-achievements
scripts/gau.sh starter             --repo YOUR_LOGIN/my-achievements
scripts/gau.sh quickdraw           --repo YOUR_LOGIN/my-achievements
scripts/gau.sh yolo                --repo YOUR_LOGIN/my-achievements [--reviewer FRIEND]
scripts/gau.sh pull-shark          --repo YOUR_LOGIN/my-achievements --count 16
scripts/gau.sh pair-extraordinaire --repo YOUR_LOGIN/my-achievements --coauthor FRIEND
scripts/gau.sh campaign <init|next|status|cron> --repo YOUR_LOGIN/my-achievements
scripts/gau.sh check [LOGIN]
scripts/gau.sh progress [LOGIN]
scripts/gau.sh install-workflow [--project PATH]
```

| Flag | Meaning |
|---|---|
| `--repo OWNER/NAME` | your target repository (must be yours; created if missing) |
| `--private` | create the target as private if it does not exist (public counts more reliably) |
| `--sleep N` | seconds between write calls (default 3) |
| `--dry-run` | print every API call instead of making it |
| `-y, --yes` | skip the confirmation prompt |

<br>

## 🛡️ Safety

- ✅ Writes **only** to the repository you name, and only if you own it.
- ✅ Uses your existing `gh` login; GAU never prints or stores tokens.
- ✅ Caps (Pull Shark 16, Pair Extraordinaire 10), pauses between writes, a confirmation before anything.
- ✅ Everything GAU creates is labelled as GAU's — nothing is disguised.
- ❌ No extra accounts (GitHub allows one free personal account per person), no star trading, no auto-posted answers, no payments.

<br>

## 📁 Project structure

```text
.
├── .claude/skills/
│   ├── github-achievements/SKILL.md              # skill 1: unlock achievements (start here)
│   └── achievement-driven-workflow/              # skill 2: real work → PRs, while you code
│       ├── SKILL.md
│       └── tutorials/                            # pair, contribute, answer, grow stars, sponsor
├── AGENTS.md                                     # pointer for other AI agents
├── achievements/                                 # one playbook per achievement
├── assets/badges/                                # badge artwork
├── data/achievements.json                        # machine-readable catalog
├── scripts/
│   ├── gau.sh                                    # entry point
│   ├── campaign.sh                               # multi-day plan: init / next / status / cron
│   ├── preflight.sh  check.sh  progress.sh       # read-only
│   ├── install-workflow.sh                       # installs skill 2 into your projects
│   ├── quickdraw.sh  yolo.sh  pull-shark.sh  pair-extraordinaire.sh
│   └── lib.sh                                    # shared helpers (gh api REST)
├── tests/smoke.sh                                # offline dry-run tests
└── tools/readme/                                 # README generator (edit the templates here)
```

<br>

## ❓ FAQ

<details>
<summary><b>I ran a playbook but the badge isn't there.</b></summary>

Achievements are computed asynchronously: usually minutes, sometimes hours.
Check that achievements are visible in your profile settings and that the
target is public. For YOLO, run it again with `--reviewer` and a friend who is a
collaborator on the repository.
</details>

<details>
<summary><b>Can I delete the repository afterwards?</b></summary>

Wait until the badges show up. Earned badges generally stay, but GitHub does not
document it, so keeping the repository is the safe choice.
</details>

<details>
<summary><b>My cron job says gh is not logged in.</b></summary>

Cron runs without your shell profile. Run `gh auth status` inside the cron line
to check, or export `GH_TOKEN` for it.
</details>

<details>
<summary><b>Does it work on GitHub Enterprise?</b></summary>

Achievements are a github.com feature. GAU targets github.com only.
</details>

<br>

## 🗺️ Roadmap

- [x] Quickdraw, YOLO, Pull Shark, Pair Extraordinaire playbooks
- [x] Guided Galaxy Brain, Starstruck, Public Sponsor
- [x] Target repository flow + multi-day campaigns
- [x] Retired/secret badge catalog with artwork
- [x] Progress (current count → next tier) with `progress`
- [x] Workflow skill + tutorials for every achievement that needs other people
- [ ] Auto-detect when experimental badges come back
- [ ] More README translations

<br>

## 🤝 Contributing

Found a new badge, a changed threshold or a better recipe?
[Open an issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
or read [CONTRIBUTING.md](CONTRIBUTING.md). If GAU helped you, a ⭐ helps others find it.

## 📚 Sources and credits

GitHub publishes no official list of achievements. GAU's catalog is cross-checked against:

- [drknzz/GitHub-Achievements](https://github.com/drknzz/GitHub-Achievements) — badge artwork (MIT, see [`assets/badges/LICENSE-drknzz`](assets/badges/LICENSE-drknzz)) and layout inspiration
- [Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements) — the reference community list
- [GitHub Community — achievements incident, 2026-03-27](https://github.com/orgs/community/discussions/190842)
- [GitHub Community — How to get YOLO](https://github.com/orgs/community/discussions/19146)
- [GitHub Community — Getting Pair Extraordinaire](https://github.com/orgs/community/discussions/157912)
- [githubcity.blog](https://githubcity.blog/github-achievements/) · [gh-achievements.vercel.app](https://gh-achievements.vercel.app/achievements/)

Badge designs are GitHub's. GAU is a community project, [MIT](LICENSE)-licensed,
and not affiliated with or endorsed by GitHub.

<div align="center">
<br>
<img src="assets/badges/pull-shark-gold.png" width="64"> <img src="assets/badges/pair-extraordinaire-gold.png" width="64"> <img src="assets/badges/galaxy-brain-gold.png" width="64"> <img src="assets/badges/starstruck-gold.png" width="64">
</div>

# GAU: GitHub Achievements Unlocker

GAU is a toolkit for AI coding agents. You paste a prompt into your agent, and
it works through GitHub's achievements on your account:
the quick ones in a few days, the higher tiers through real pull requests in
the projects you already have.

<p>
<img src="assets/badges/quickdraw.png" alt="Quickdraw" width="72">
<img src="assets/badges/yolo.png" alt="YOLO" width="72">
<img src="assets/badges/pull-shark-gold.png" alt="Pull Shark, gold" width="72">
<img src="assets/badges/pair-extraordinaire-gold.png" alt="Pair Extraordinaire, gold" width="72">
<img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="72">
<img src="assets/badges/starstruck.png" alt="Starstruck" width="72">
<img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="72">
</p>

Works with Claude Code, Codex, Cursor, Gemini CLI and any agent that can run
shell commands. [Leia em português](README.pt-BR.md).

## How it works

1. You paste a prompt into your agent.
2. The agent clones GAU to `~/.gau/repo` and gets a repository ready on your
   account. If you use the GitHub CLI, it creates `my-achievements` for you;
   otherwise you set up the CLI once and it continues from there.
3. It works in that repository a little every day for a week, then helps you
   with the higher tiers in your own projects.

GAU only writes to repositories you own, and every issue and pull request it
opens says that GAU made it.

## Achievements

### Automated

|  | Achievement | How to get it | Tiers | Reach |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/quickdraw.png" alt="Quickdraw" width="64"> | Quickdraw | Close an issue or a pull request within 5 minutes of opening it | One tier | Automated |
| <img src="assets/badges/yolo.png" alt="YOLO" width="64"> | YOLO | Merge a pull request without a code review | One tier | Automated |
| <img src="assets/badges/pull-shark.png" alt="Pull Shark" width="64"> | Pull Shark | Get pull requests merged | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/pull-shark.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-bronze.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-silver.png" width="44"></td><td align="center"><img src="assets/badges/pull-shark-gold.png" width="44"></td></tr><tr><td align="center">2</td><td align="center">16</td><td align="center">128</td><td align="center">1024</td></tr></table> | Script up to Bronze. Silver and Gold through the <a href="#maintenance-sweep">maintenance sweep</a> and the <a href=".claude/skills/achievement-driven-workflow/SKILL.md">workflow skill</a>. |
| <img src="assets/badges/pair-extraordinaire.png" alt="Pair Extraordinaire" width="64"> | Pair Extraordinaire | Co-author a merged pull request | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/pair-extraordinaire.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-bronze.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-silver.png" width="44"></td><td align="center"><img src="assets/badges/pair-extraordinaire-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">10</td><td align="center">24</td><td align="center">48</td></tr></table> | Script up to Bronze with a friend. Beyond: <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md">pairing</a> or <a href=".claude/skills/achievement-driven-workflow/tutorials/pair-with-ai.md">an AI agent</a>. |

### With a tutorial

These depend on other people or on a payment, so GAU guides you instead of
acting for you.

|  | Achievement | How to get it | Tiers | Reach |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/galaxy-brain.png" alt="Galaxy Brain" width="64"> | Galaxy Brain | Answers accepted in GitHub Discussions | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/galaxy-brain.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-bronze.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-silver.png" width="44"></td><td align="center"><img src="assets/badges/galaxy-brain-gold.png" width="44"></td></tr><tr><td align="center">2</td><td align="center">8</td><td align="center">16</td><td align="center">32</td></tr></table> | <a href=".claude/skills/achievement-driven-workflow/tutorials/answer-questions.md">Tutorial</a> |
| <img src="assets/badges/starstruck.png" alt="Starstruck" width="64"> | Starstruck | A repository of yours gets stars | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/starstruck.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-bronze.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-silver.png" width="44"></td><td align="center"><img src="assets/badges/starstruck-gold.png" width="44"></td></tr><tr><td align="center">16</td><td align="center">128</td><td align="center">512</td><td align="center">4096</td></tr></table> | <a href=".claude/skills/achievement-driven-workflow/tutorials/grow-stars.md">Tutorial</a> |
| <img src="assets/badges/public-sponsor.png" alt="Public Sponsor" width="64"> | Public Sponsor | Sponsor someone through GitHub Sponsors | One tier | <a href=".claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md">Tutorial</a> |

### Not available

|  | Achievement | How to get it | Tiers | Status |
| :-: | --- | --- | :-: | --- |
| <img src="assets/badges/heart-on-your-sleeve.png" alt="Heart On Your Sleeve" width="64"> | Heart On Your Sleeve | React to something with a heart | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/heart-on-your-sleeve.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-bronze.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-silver.png" width="44"></td><td align="center"><img src="assets/badges/heart-on-your-sleeve-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">16</td><td align="center">128</td><td align="center">?</td></tr></table> | Disabled since 2026 (experimental) |
| <img src="assets/badges/open-sourcerer.png" alt="Open Sourcerer" width="64"> | Open Sourcerer | PRs merged in several public repositories | <table><tr><th>Default</th><th>Bronze</th><th>Silver</th><th>Gold</th></tr><tr><td align="center"><img src="assets/badges/open-sourcerer.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-bronze.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-silver.png" width="44"></td><td align="center"><img src="assets/badges/open-sourcerer-gold.png" width="44"></td></tr><tr><td align="center">1</td><td align="center">8</td><td align="center">16</td><td align="center">64</td></tr></table> | Disabled since 2026 (experimental) |
| <img src="assets/badges/arctic-code-vault-contributor.png" alt="Arctic Code Vault Contributor" width="64"> | Arctic Code Vault Contributor | Code in the 2020 GitHub Archive Program | One tier | Retired |
| <img src="assets/badges/mars-2020-contributor.png" alt="Mars 2020 Contributor" width="64"> | Mars 2020 Contributor | Code used by the Ingenuity helicopter | One tier | Retired |

Two more exist but are out of reach: Finishing Touch, for pull requests that
improve GitHub's own interface, and the three Proxima badges, for GitHub staff.
Profile highlights such as PRO and Developer Program Member are listed in
[retired-and-secret.md](achievements/retired-and-secret.md). The full catalog,
with thresholds and sources, is in [data/achievements.json](data/achievements.json).

## Getting started

There are two ways in. To see which one is yours, run:

```bash
gh auth status
```

If it says you are logged in to github.com, take the quick path. If the
command is not found or you are not logged in, take the manual path once;
from then on, the quick path works for you too.

### Quick path: you already use the GitHub CLI

Copy this prompt into your agent, from any folder. There is nothing to edit:
the agent creates a public repository called `my-achievements` on your account,
or uses it if it already exists. To use another name, change it in the prompt.

```text
Use GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) as your toolkit:
clone it to ~/.gau/repo and follow .claude/skills/github-achievements/SKILL.md.
I already use the GitHub CLI. Create a public repository called my-achievements on my
account, or use it if it already exists. Then set up a 7-day campaign with every
achievement GAU automates. Show me the plan and wait for my yes before creating anything.
Run today's share, then schedule the next days with your scheduler if you have one,
or give me the crontab line.
```

What the agent does, in order:

1. Clones GAU to `~/.gau/repo`.
2. Runs `gau.sh setup --check` to confirm the GitHub CLI is installed and signed in.
3. Shows you the plan: repository, achievements, pull requests per day.
4. After your yes, creates the repository if needed and saves the campaign plan in it.
5. Runs today's share and schedules the rest of the week.

### Manual path: first time with the GitHub CLI

Do this once.

1. Install the GitHub CLI.

   | System | Command |
   | --- | --- |
   | macOS | `brew install gh` |
   | Windows | `winget install --id GitHub.cli`, then use GAU from WSL or Git Bash |
   | Debian, Ubuntu | `sudo apt install gh` |
   | Others | [installation guide](https://github.com/cli/cli#installation) |

2. Sign in. Choose GitHub.com, HTTPS and "Login with a web browser", then enter
   the code it shows you in the browser.

   ```bash
   gh auth login --scopes repo
   ```

3. Check that it worked. It should say you are logged in to github.com.

   ```bash
   gh auth status
   ```

4. Paste the quick path prompt above.

If you prefer to create the repository yourself, do it on
[github.com/new](https://github.com/new) (public, with a README) and add
"My target repository is YOUR_LOGIN/NAME." to the prompt.

Rather have your agent walk you through these steps? Paste this instead. It
installs what is missing if you allow it, and tells you when to sign in; the
login itself stays in your browser.

```text
I want to use GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) but
the GitHub CLI is not set up on this machine. Clone GAU to ~/.gau/repo, read
.claude/skills/github-achievements/SKILL.md and walk me through the manual setup path,
one step at a time. I will sign in myself when you tell me to. Then continue with the
quick path and a 7-day campaign on a repository called my-achievements.
```

### More prompts

These assume either path is done.

<details>
<summary>Continue the campaign by hand, once a day</summary>

```text
Continue my GAU campaign on my-achievements (toolkit in ~/.gau/repo):
run "campaign next", then show me "campaign status".
```
</details>

<details>
<summary>Quickdraw, YOLO and Pull Shark right now</summary>

```text
Use GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-): clone it to
~/.gau/repo and follow .claude/skills/github-achievements/SKILL.md.
On my repository my-achievements, run the starter pack now: Quickdraw, YOLO and the
base tier of Pull Shark. Dry-run first and wait for my yes.
```
</details>

<details>
<summary>Maintenance pull requests across all your repositories</summary>

```text
Use GAU (toolkit in ~/.gau/repo). Run "maintain scan --all" on my account and show me
what it finds. After I approve, open one pull request per fix, at most 10 today.
```
</details>

<details>
<summary>Pair Extraordinaire with a friend</summary>

```text
Use GAU (toolkit in ~/.gau/repo, skill .claude/skills/github-achievements/SKILL.md).
Add Pair Extraordinaire to my campaign on my-achievements, 10 PRs over 7 days.
My co-author is @FRIEND_LOGIN and they agreed to be credited.
```
</details>

<details>
<summary>Level up while you build your own project</summary>

```text
Clone GAU (https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-) to ~/.gau/repo
and install its achievement-driven-workflow skill into this project
(~/.gau/repo/scripts/gau.sh install-workflow --project .).
From now on, ship every real change we make here as an issue when useful and a pull request.
At the end of the session, show me "gau.sh progress".
```
</details>

<details>
<summary>Galaxy Brain</summary>

```text
Use GAU's github-achievements skill to help me earn Galaxy Brain. I know TypeScript
and React. Find 5 unanswered questions in GitHub Discussions that I could answer,
and draft answers for me to review. Do not post anything.
```
</details>

<details>
<summary>Check my progress</summary>

```text
Use GAU's github-achievements skill: show my campaign status on
my-achievements, my progress toward the next tiers, and which
achievements my profile already shows.
```
</details>

## Campaigns

A campaign spreads the work over several days instead of doing it all at once.
The plan is saved in your repository as `.gau/campaign.conf`, and progress is
read back from its issues and pull requests, so the daily step can run from
any machine, as often as you like, and only does what is still due.

| Day | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| Quickdraw | 1 | | | | | | |
| YOLO | 1 | | | | | | |
| Pull Shark, 16 PRs | 3 | 3 | 2 | 2 | 2 | 2 | 2 |

The daily step can come from your crontab, from your agent's scheduler, or
from you pasting the daily prompt. GitHub Actions is not used: its terms
reserve hosted runners for work on the repository's own software.

## Higher tiers

The campaign scripts stop at Bronze. Silver and Gold from empty pull requests
would be bulk inauthentic activity under GitHub's
[Acceptable Use Policies](https://docs.github.com/en/site-policy/acceptable-use-policies/github-acceptable-use-policies),
which is how accounts get flagged. GAU reaches the top tiers through pull
requests that change something real, and automates as much of that as it can.

| Achievement | Campaign | Beyond the campaign |
| --- | --- | --- |
| Pull Shark | 16 | [maintenance sweep](#maintenance-sweep), [workflow skill](#workflow-skill), [upstream contributions](.claude/skills/achievement-driven-workflow/tutorials/contribute-to-bigger-projects.md) |
| Pair Extraordinaire | 10, with a friend | [pairing with friends](.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md), [AI co-authorship](.claude/skills/achievement-driven-workflow/tutorials/pair-with-ai.md) |
| Galaxy Brain | | [answering questions](.claude/skills/achievement-driven-workflow/tutorials/answer-questions.md) |
| Starstruck | | [growing a project](.claude/skills/achievement-driven-workflow/tutorials/grow-stars.md) |
| Public Sponsor | | [sponsoring a maintainer](.claude/skills/achievement-driven-workflow/tutorials/sponsor-someone.md) |

### Maintenance sweep

`maintain` looks through every repository you own for work that should be done
anyway, and proposes each fix as its own pull request:

- GitHub Actions pinned to an old major version, such as `actions/checkout@v3`
- no Dependabot configuration in a repository that has dependencies
- no README
- no license, if you choose one with `--license`

```bash
~/.gau/repo/scripts/gau.sh maintain scan --all
~/.gau/repo/scripts/gau.sh maintain fix --all --max 10 --merge
```

`--merge` merges each pull request once its checks pass. Without it, the pull
requests stay open for you to review. Running it again never opens the same
fix twice.

### Workflow skill

A second skill, `achievement-driven-workflow`, changes how your agent ships
code in your own projects: an issue when it helps, a branch, a pull request
with a real description, a merge. Large features become a short stack of pull
requests that each pass tests on their own. When a dependency is broken, it
suggests fixing it upstream. It keeps the co-author trailer your agent adds,
which some users report counts toward Pair Extraordinaire.

```bash
~/.gau/repo/scripts/gau.sh install-workflow                         # every project (Claude Code)
~/.gau/repo/scripts/gau.sh install-workflow --project ~/code/my-app  # one project, any agent
~/.gau/repo/scripts/gau.sh progress                                 # counts and next tier
```

## What GAU will not do

- Write to repositories you don't own.
- Create or use extra accounts. GitHub allows one free personal account per person.
- Add a co-author or reviewer who has not agreed.
- Trade or buy stars, or post answers and comments for you.
- Spend money.
- Disguise its activity. Everything it creates is labelled.

## Project layout

```text
.claude/skills/github-achievements/          skill 1: unlock achievements
.claude/skills/achievement-driven-workflow/  skill 2: real work as pull requests, with tutorials
achievements/                                one playbook per achievement
assets/badges/                               badge artwork
data/achievements.json                       catalog
scripts/gau.sh                               entry point for every command
scripts/setup.sh                             checks the GitHub CLI, creates the target repository
scripts/campaign.sh                          multi-day plans
scripts/maintain.sh                          maintenance sweep
tests/smoke.sh                               offline tests (dry-run)
tools/readme/                                generates both READMEs
```

## FAQ

<details>
<summary>I ran a playbook and the badge isn't on my profile.</summary>

Achievements are computed in the background, usually within minutes and
sometimes after a day or more. Check that **Show Achievements on my profile**
is on in your profile settings and that the repository is public. If YOLO is
missing, run it again with `--reviewer` and a friend who is a collaborator.
</details>

<details>
<summary>Can I delete the repository afterwards?</summary>

Wait until the badges appear. Earned badges generally stay, but GitHub does
not document it, so keeping the repository is the safe choice.
</details>

<details>
<summary>My cron job says gh is not logged in.</summary>

Cron runs without your shell profile. Add `gh auth status` to the cron line to
check, or export `GH_TOKEN` for it.
</details>

<details>
<summary>Does it work on GitHub Enterprise?</summary>

No. Achievements only exist on github.com.
</details>

## Contributing

Found a new badge, a changed threshold or a better recipe?
[Open an issue](https://github.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/issues/new)
or read [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits

GitHub publishes no official list of achievements. GAU's catalog is checked against
[Schweinepriester/github-profile-achievements](https://github.com/Schweinepriester/github-profile-achievements),
GitHub Community threads on the
[March 2026 incident](https://github.com/orgs/community/discussions/190842),
[YOLO](https://github.com/orgs/community/discussions/19146),
[Pair Extraordinaire](https://github.com/orgs/community/discussions/157912) and
[tier counting](https://github.com/orgs/community/discussions/214885),
[githubcity.blog](https://githubcity.blog/github-achievements/) and
[gh-achievements.vercel.app](https://gh-achievements.vercel.app/achievements/).

Badge artwork comes from
[drknzz/GitHub-Achievements](https://github.com/drknzz/GitHub-Achievements)
(MIT, see [assets/badges/LICENSE-drknzz](assets/badges/LICENSE-drknzz)); the
badge designs are GitHub's. GAU is released under the [MIT license](LICENSE)
and is not affiliated with GitHub.

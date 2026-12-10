# 🧠 Answer questions — Galaxy Brain

<img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/galaxy-brain.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/galaxy-brain-bronze.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/galaxy-brain-silver.png" width="48"> <img src="https://raw.githubusercontent.com/ikerbrandao/Github-Achivments-Unlocker--GAU-/main/assets/badges/galaxy-brain-gold.png" width="48">

**Galaxy Brain** counts your answers that are **marked as the answer** in
GitHub Discussions (Q&A-format categories). Tiers: **2 · 8 · 16 · 32**.

Someone else decides — usually the person who asked. So the strategy is simple:
answer real questions well, where people ask them.

---

## Route A — Your own project's Discussions

Good when your project has users (even a few friends who really use it).

### A.1 Turn on Discussions

**Settings → General → Features → ✅ Discussions** → **Set up discussions**.
GitHub creates a **Q&A** category (format "Question / Answer") by default.

### A.2 Send questions there

- Add to your README: "*Questions? Ask in [Discussions](../../discussions/categories/q-a).*"
- Add an issue template config that points questions to Discussions
  (`.github/ISSUE_TEMPLATE/config.yml`):
  ```yaml
  blank_issues_enabled: true
  contact_links:
    - name: ❓ Ask a question
      url: https://github.com/YOUR_LOGIN/YOUR_REPO/discussions/categories/q-a
      about: Questions and help go to Discussions.
  ```
- When a question arrives as an issue, convert it: issue page → **Convert to discussion** → Q&A.

### A.3 Answer, and let the asker mark it

Reply with a complete answer (steps, code, link to docs). The asker clicks
**Mark as answer**. Maintainers *can* mark answers too, but marking your own
answers is not the same as someone finding them useful — leave it to the asker
and nudge kindly: "*If this solved it, could you mark it as the answer? It
helps the next person.*"

### With a friend

A friend who genuinely uses your project is a perfect first asker: ask them to
post the questions they really had while installing or using it, in
Discussions instead of chat. Don't stage fake Q&A — real questions improve your
docs, fake ones don't.

---

## Route B — Bigger projects' Discussions (fastest way to 32)

Many popular projects run their support on Discussions. Pick ones you know.

### B.1 Find unanswered questions

On a project's Discussions page, filter **Unanswered**, or search:

```text
https://github.com/OWNER/REPO/discussions?discussions_q=is%3Aunanswered
https://github.com/orgs/community/discussions?discussions_q=is%3Aunanswered   # GitHub's own forum
```

Look for questions that are recent (< 2 weeks), specific, and in your stack.

### B.2 Write an answer that gets marked

1. **Reproduce** the problem (clone, minimal example) before answering.
2. Start with the **fix**, then the **why**:
   ~~~markdown
   You need to pass `--legacy-peer-deps` because X depends on react@17:

   ```bash
   npm install --legacy-peer-deps
   ```

   Why: … (link to the docs/issue)
   ~~~
3. Show working code or the exact config, not general advice.
4. If unsure, say what you tested and on which version.
5. Come back in 1–2 days: answer follow-ups, then ask politely for the mark.

### B.3 With an AI agent

The agent can find candidate questions and draft answers. **You** reproduce,
check and post them yourself — never let an agent post on your behalf, and
never paste an answer you did not verify.

---

## Pace

| Tier | Accepted answers | Realistic pace |
|---|---|---|
| Base | 2 | a week of answering 1 question a day |
| 🥉 Bronze | 8 | ~1 month |
| 🥈 Silver | 16 | ~2 months |
| 🥇 Gold | 32 | ~3–4 months |

## Don't

- Ask a friend to post questions just so you can answer them, or to mark answers that didn't help.
- Use a second account to ask and accept.
- Post generic or AI-generated answers you haven't tested.

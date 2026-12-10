# 🧠 Galaxy Brain

| | |
|---|---|
| **How it's earned** | Have answers **accepted** in GitHub Discussions (Q&A categories) |
| **Tiers** | Base: 2 · 🥉 Bronze: 8 · 🥈 Silver: 16 · 🥇 Gold: 32 |
| **GAU status** | 🟡 Guided — a person must accept your answer |

An answer only counts when **someone else** marks it as the answer. The agent
can find questions you are able to answer and help you draft, but **you** read,
test and post every answer.

## Steps the agent guides

1. Ask which languages, tools or projects you know well.
2. Search for unanswered questions in Q&A discussion categories, for example:
   ```bash
   gh search repos --topic <your-stack> --sort stars --limit 20
   # then open https://github.com/<owner>/<repo>/discussions/categories/q-a
   ```
   or browse https://github.com/orgs/community/discussions (GitHub's own forum).
3. For each question you pick: reproduce the problem, draft an answer with
   working code, and **show it to you** for review.
4. You post it from your account. The asker accepts it (or not).

## Rules the agent follows

- Never posts an answer itself; never posts something you have not reviewed.
- Never asks friends to accept low-effort answers, and never uses extra
  accounts to ask and accept its own questions.
- Prefers small, well-tested answers over many generic ones.

## Full tutorial

**[answer-questions](../.claude/skills/achievement-driven-workflow/tutorials/answer-questions.md)** — every step, in detail.

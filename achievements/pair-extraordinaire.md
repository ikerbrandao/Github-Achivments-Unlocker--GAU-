# 🧑‍🤝‍🧑 Pair Extraordinaire

| | |
|---|---|
| **How it's earned** | Be a **co-author** on a merged pull request |
| **Tiers** | Base: 1 · 🥉 Bronze: 10 · 🥈 Silver: 24 · 🥇 Gold: 48 |
| **GAU status** | 🟢 Automated (needs a consenting collaborator) |
| **Script** | [`scripts/pair-extraordinaire.sh`](../scripts/pair-extraordinaire.sh) |

## Steps the agent runs

1. Ask you **who** your co-author is. It must be a real person who agreed.
2. Look up their no-reply address: `ID+login@users.noreply.github.com`.
3. Open a pull request whose commit ends with:
   ```
   Co-authored-by: Their Name <ID+login@users.noreply.github.com>
   ```
4. Squash-merge it with the same trailer in the merge commit.

```bash
scripts/gau.sh pair-extraordinaire --repo YOUR_LOGIN/my-achievements --coauthor their-login
scripts/gau.sh pair-extraordinaire --repo YOUR_LOGIN/my-achievements --coauthor "Their Name <their@email.com>"
```

## Gotchas

- The email in the trailer must belong to the co-author's GitHub account. The
  no-reply address always does; a personal email only if it is on their account.
- Both of you are credited: this is a great one to swap with a friend
  (each of you co-authors the other's PR).
- Never put someone in a trailer without asking them: their profile will show
  the contribution.

## Beyond Bronze

Silver (24) and Gold (48) come from real pairing. Step-by-step: pairing sessions,
review suggestions, async co-authoring and a realistic pace —
**[tutorial: pair with a friend](../.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md)**.

No friend available? Real work with an AI agent leaves co-author trailers too;
community reports say some of them count (not guaranteed):
**[tutorial: pair with an AI agent](../.claude/skills/achievement-driven-workflow/tutorials/pair-with-ai.md)**.

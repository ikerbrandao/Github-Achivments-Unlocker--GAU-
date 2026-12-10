# ⚡ Quickdraw

| | |
|---|---|
| **How it's earned** | Close an issue or a pull request within **5 minutes** of opening it |
| **Tiers** | None (single badge) |
| **GAU status** | 🟢 Automated |
| **Script** | [`scripts/quickdraw.sh`](../scripts/quickdraw.sh) |

## Steps the agent runs

1. `scripts/preflight.sh` — read-only checks.
2. `scripts/quickdraw.sh` — works in your target repository (created if missing), opens an issue, closes it in the same second.

```bash
scripts/gau.sh quickdraw --repo YOUR_LOGIN/my-achievements
```

## Manual alternative

1. Open any repository you own → **Issues** → **New issue** → any title → **Submit**.
2. Click **Close issue** right away.

## Gotchas

- The repository must have **Issues** enabled (new repositories do).
- The badge usually appears within minutes; it can take a few hours.

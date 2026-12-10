# 🤠 YOLO

| | |
|---|---|
| **How it's earned** | Merge a pull request **without a code review** |
| **Tiers** | None (single badge) |
| **GAU status** | 🟢 Automated |
| **Script** | [`scripts/yolo.sh`](../scripts/yolo.sh) |

## Steps the agent runs

1. Create branch `gau/yolo-*` from the default branch.
2. Commit one small file (`.gau/yolo.md`) through the API.
3. Open a pull request.
4. *(optional)* Request a review from a collaborator.
5. Merge it immediately (squash), then delete the branch.

```bash
scripts/gau.sh yolo --repo YOUR_LOGIN/my-achievements
# most reliable variant: a friend is a collaborator on your target repository
scripts/gau.sh yolo --repo YOUR_LOGIN/my-achievements --reviewer their-login
```

## Gotchas

- Community reports disagree on whether a review must have been **requested**.
  Many accounts get YOLO just by merging their own PR; others only got it after
  requesting a review from a collaborator and merging before the review arrived
  ([discussion #19146](https://github.com/orgs/community/discussions/19146)).
  GAU tries the simple path first. If nothing shows after a few hours, run
  again with `--reviewer`.
- The reviewer must be a **real person** who accepted your collaborator
  invitation. Do not create a second account: GitHub's Terms of Service allow
  one free personal account per person.
- A branch protection rule that requires reviews will block the merge.
- This PR also counts towards **Pull Shark**.

Setting up a friend as reviewer, step by step:
**[tutorial: pair with a friend → YOLO](../.claude/skills/achievement-driven-workflow/tutorials/pair-with-a-friend.md#part-5--yolo-with-a-friend)**.

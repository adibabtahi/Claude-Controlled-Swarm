---
name: checkpoint
description: Use when the user says "checkpoint", "save point", "snapshot", "undo the agents" or "restore", and before risky or multi-agent edits. Saves and restores the working tree without touching branches or history.
---

# Checkpoint

Uses `scripts/checkpoint.sh` in this skill's folder. Run it from inside the project's git repo.

```
bash <skill folder>/scripts/checkpoint.sh save [label]
bash <skill folder>/scripts/checkpoint.sh list
bash <skill folder>/scripts/checkpoint.sh diff <name>
bash <skill folder>/scripts/checkpoint.sh restore <name>
```

- Saves tracked and untracked files (not ignored ones) under `refs/checkpoints/`. Branches, commits and staging stay as they were.
- **Restore changes files, so ask first** and show `diff`. It saves a `before-restore` checkpoint automatically. Files created after the checkpoint and never staged or committed are left in place; list them for the user.
- No git repo: copy the files about to change to a folder outside the project. Don't run `git init` without asking.

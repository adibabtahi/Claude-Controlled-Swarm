---
name: ship-check
description: Use when the user says "ship", "release", "ready to publish", "commit this" or "open a PR". Runs pre-release checks and drafts the commit, PR text or changelog.
---

# Ship Check

Follow `../../shared/rules.md`.

1. Show what would ship: `git status` and the diff summary.
2. Look for secrets, debug prints, commented-out code, TODOs added in this change, large or generated files and missing ignore rules.
3. Run the project's build, tests and linter, whichever exist.
4. Check that version number, README and changelog match the change.
5. Give a verdict: **ready**, or **blocked** with the reasons.
6. Draft the commit message or PR text in the project's existing style.

Never commit, push, tag or publish without a clear yes.

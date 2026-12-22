---
name: review-changes
description: Use when the user says "review", "check my code", "look over the diff" or wants a second opinion before merging. Reports real problems ranked by severity without editing files.
---

# Review Changes

Follow `../../shared/rules.md`. Read-only unless the user asks for fixes.

1. Scope: the uncommitted diff, else the branch against its base, else the files named.
2. Read the callers and related code, not only the changed lines.
3. Look for, in order: wrong behavior, data loss, security holes (secrets, unchecked input, trusting the client), unhandled errors and edge cases, leaks and performance traps, missing tests.
4. Verify each finding in the code. Drop style opinions and guesses.
5. Report each as: severity, `file:line`, what goes wrong and when, suggested fix.

If nothing real turns up, say so. A fresh reviewer agent is worth it for large or risky changes.

---
name: bug-hunt
description: Use when the user reports a bug, crash, error, stack trace or "it doesn't work", or says "debug this" or "bug hunt". Reproduces, finds the root cause, fixes it and proves the fix.
---

# Bug Hunt

Follow `../../shared/rules.md`.

1. Get the facts: exact error, steps, expected and actual result, what changed recently (`git log`, `git diff`).
2. **Reproduce** with the smallest command or test. If you can't, say so and add logging, or ask for the output.
3. List the likely causes, then test them one at a time. Change nothing until evidence points to a cause.
4. Fix the root cause with the smallest change. Don't hide it with a blank try/catch or a delay.
5. Prove it: the reproduction fails before and passes after. Run the existing tests.
6. Search for the same mistake elsewhere. Report cause, fix, proof and remaining doubt.

After two failed fixes, stop and re-check your assumptions, then tell the user what is ruled out. Use agents only to investigate separate hypotheses, read-only.

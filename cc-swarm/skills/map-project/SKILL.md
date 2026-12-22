---
name: map-project
description: Use when the user says "map this project", "explain this codebase", "onboard me", or before changing a large unfamiliar repo. Produces a short, verified map of how it works.
---

# Map Project

Follow `../../shared/rules.md`. Read-only.

1. Read the README, manifests, config and entry points. Skip vendored and generated folders.
2. Trace one main flow from start to finish.
3. Report: what it does, how to run and test it, the main folders, the traced flow, conventions to copy, and fragile spots.
4. Cite file paths. Mark anything inferred, and say which parts you didn't read.

For a large repo, up to 4 read-only agents may each map a separate area.

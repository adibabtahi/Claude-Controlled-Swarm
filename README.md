# Claude-Controlled-Swarm

A Claude plugin for splitting work across multiple agents, with everyday workflow skills. It asks how many agents to use instead of flooding the chat with them.

## Install (Claude Code)

```
/plugin marketplace add adibabtahi/Claude-Controlled-Swarm
/plugin install controlled-swarm@claude-controlled-swarm
```

## Skills

| Skill | Say | What it does |
|---|---|---|
| spec | "spec this" | Turns an idea into a short plan |
| map-project | "map this project" | Explains a codebase |
| controlled-swarm | "swarm" | Splits a task across agents |
| studio | "studio" | Agents with roles |
| auto-pilot | "continue the project" | Resumes and does the next chunk |
| game-dev | game work | Game bible and feel rules |
| bug-hunt | "debug this" | Reproduce, fix, prove |
| review-changes | "review" | Ranked findings, no edits |
| checkpoint | "checkpoint", "restore" | Undo point for risky edits |
| studio-plugin | plugin work | Undo, cleanup, theme and widget checks |
| cancel-swarm | "cancel" | Stops safely |
| ship-check | "ready to ship?" | Pre-release checks |
| handoff | "handoff" | Notes for the next session |

Typical flow: spec, checkpoint, swarm or studio, review-changes, ship-check, handoff.

## Also included
- A hook that checkpoints uncommitted work before a sub-agent starts (Claude Code).
- `cc-swarm/shared/direction.md` and `cc-swarm/shared/code-style.md`: edit these to set your own taste.
- `cc-swarm/tests/triggers.md`: prompts to check the right skill loads.

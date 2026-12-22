---
name: cancel-swarm
description: Use when the user says "cancel", "stop the swarm", "abort" or "stop the agents" during agent work. Stops safely, keeps finished work and reports the state of the project.
---

# Cancel Swarm

1. Start no new agents. Stop running ones if the tool allows it. If it doesn't, say they may still finish and write files.
2. Keep all finished work. Don't revert or delete anything unless asked.
3. Check the real state (`git status`, or list the changed files). Flag half-written files and broken references.
4. Report: finished, partly done, not started, and what is unsafe to use as it is.
5. Offer two options: finish the half-done pieces, or restore the last checkpoint (checkpoint skill). Then wait.

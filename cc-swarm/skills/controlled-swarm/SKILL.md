---
name: controlled-swarm
description: Use when the user says "swarm" or wants a big task split across parallel agents. Plans first, asks how many, merges and tests. Works one piece at a time if no sub-agent tool exists.
---

# Controlled Swarm

Run several agents in parallel to get a big task done faster, without wasting usage or producing a mess. The swarm only starts after a plan the user has agreed to.

Why the caution: in Anthropic's own testing, multi-agent systems used many times the tokens of a single chat, and they only paid off when the work split into truly independent parts. Coding work often has few such parts. More agents is not automatically better.

## Before you start

- **No task:** if this skill was invoked with nothing to do, and neither the conversation nor the project files say what the task is, ask what it is and stop.
- **No sub-agent tool:** say so in one line, then do the pieces yourself, one at a time, in dependency order. Wherever this skill says "agent", that means one pass by you. Skip the agent-count question. A review pass is then a self-review, so call it that.
- **Question cap:** ask at most 5 questions in total before starting, counted across all Controlled Swarm skills in use, not 5 per skill. Assume defaults for the rest and state them.
- **Missing tools:** with no task-list tool, keep a short progress list in your replies. If the code can't be compiled or tested here (Unity code outside the editor, for example), do cross-reference checks: every referenced class, method, field, signature, file and asset name exists and matches. Report these as static checks, not as a compile or test pass.

## 0. Is a swarm worth it?

Match the effort to the task:

- **One piece, or pieces that depend on each other:** don't swarm. Do it yourself and say why in one line.
- **2 to 4 independent pieces:** swarm with 2 to 4 agents.
- **5 or more independent pieces:** use at most 5 agents, and give an agent several related pieces instead of adding more agents.

Dependent steps stay with you. Agents can't talk to each other; they only report back to you, so anything they must share goes in their briefs.

## 1. Plan (no agents yet)

1. Restate the goal in one or two lines.
2. If the goal is big or vague, interview first: ask questions in one batch (at most 5) until you could write a short spec of what is in, what is out, and what "done" means. Only ask what you can't find by reading the files; read the repo for conventions instead of asking.
3. Split the work into pieces that are truly independent: different files or areas, and no piece needs another piece's output.
4. Ask the user how many agents to use. Offer 2, 3 or 5 as choices, recommend the number of independent pieces you found (never more than that), and say that cost grows with the agent count. If the user doesn't answer, use 3.
5. Show the plan: one line per agent with its task, the files it may touch, and the pass/fail check that proves its piece works. Ask for a go-ahead before starting.
6. Keep the plan and progress in the task list, not in extra files, so a stop or a resume never depends on memory.

## 2. Brief each agent

Each agent starts with no context, so its brief must stand alone. Vague briefs cause misread tasks and duplicated work. Include:

- **Objective:** the overall goal and its own piece of it.
- **Boundaries:** the only files or areas it may change, what is off limits, and which pieces other agents own. No two agents share a file.
- **Conventions:** the project's naming, style and spelling of names, plus an existing file to copy the pattern from. If the project is a game, also use the game-dev skill and give every agent the game bible.
- **Scope:** how complete to be. Left alone, agents build the minimum, so say if you want edge cases, error states and the natural follow-on handled.
- **Output:** the actual finished files written into the files it owns, and a short summary back: what changed, the file paths, assumptions made, and the check it ran with its output. No long pasted code in the summary.
- **Check:** a command or test that passes or fails, so the agent can verify its own work.
- **Stop rule:** if it fails the same way twice, or hits something it doesn't understand, it stops and reports instead of looping or guessing.

If the tool allows choosing a model per agent, use the strongest for planning and merging and a lighter one for simple, well-defined pieces.

Start all agents together in one step so they really run in parallel.

## 3. Incorporate

- Read the agents' files, not just their summaries.
- Check for conflicts, duplicated code, and pieces that don't fit together (mismatched names, signatures or types).
- Fix the seams yourself. Don't start new agents just to glue things together.
- If an agent stopped or failed, say so, and either redo that piece yourself or ask the user.

## 4. Make it better

Use one fresh reviewer agent that hasn't seen the work being produced, and have it check the merged result against the goal or spec. Tell it to report real gaps (missing requirements, bugs, untested edge cases) and to skip style, because a reviewer asked to find problems will always find something, and fixing all of it adds needless layers. Fix what matters. Do at most 2 rounds, stop earlier when a round finds nothing meaningful, and don't add features nobody asked for.

## 5. Check and report

Run the project's existing tests or a quick check, using only what is already installed. Show evidence: the command and its output, not just "all tests pass". If no check exists, say so and name the weakest spot to try by hand. Report:

- What was built, in a few lines.
- What passed, and what could not be run here ("not tested" is a valid answer; never imply it passed).
- Any assumptions made or agents that failed.
- Return the real, finished files.

## Guardrails

- Never use "maximum capacity" or an unbounded number of agents.
- No agent starts before the user has seen the plan.
- Two agents never edit the same file.
- If an agent keeps looping or the run is costing more than the plan said, stop it and tell the user.

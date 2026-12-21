---
name: studio
description: Use when the user says "studio" or wants agents in roles (scripter, writer, editor, bug fixer, artist) to build something together. Plans roles, asks how many agents, then merges and tests.
---

# Studio

Run a small studio of agents, where each agent has a job title instead of just a slice of the work. It is the role-based version of a swarm: the makers work in parallel, and the checkers work after them on what the makers produced. Every agent costs usage, so only hire the roles the project needs, and if one or two roles would cover it, say so and just do it.

## Before you start

- **No task:** if this skill was invoked with nothing to do, and neither the conversation nor the project files say what the task is, ask what it is and stop.
- **No sub-agent tool:** say so in one line, then do the pieces yourself, one at a time, in dependency order. Wherever this skill says "agent", that means one pass by you. Skip the agent-count question. A review pass is then a self-review, so call it that.
- **Question cap:** ask at most 5 questions in total before starting, counted across all Controlled Swarm skills in use, not 5 per skill. Assume defaults for the rest and state them.
- **Missing tools:** with no task-list tool, keep a short progress list in your replies. If the code can't be compiled or tested here (Unity code outside the editor, for example), do cross-reference checks: every referenced class, method, field, signature, file and asset name exists and matches. Report these as static checks, not as a compile or test pass.

## 1. Plan the studio (no agents yet)

1. Restate the project in one or two lines. If it is big or vague, ask questions in one batch (at most 5) until you could write a short spec, but only ask what you can't find by reading the files.
2. Pick the roles the project really needs from the menu below. Skip the rest.
3. Ask the user how many agents to use. Offer 3, 4 or 6 as choices, recommend the number of roles actually needed (never more), and say that cost grows with the agent count. If the user doesn't answer, use 4.
4. Show the plan: one line per agent with its role, its task, the files it owns, and the pass/fail check for its work. Ask for a go-ahead before starting.
5. Keep the plan and progress in the task list, not in extra files.

### Role menu

Makers (work in parallel, each owns different files):

- **Scripter:** writes the code and game logic.
- **Content writer:** writes text such as story, dialogue, item and quest text, docs.
- **Creative artist:** produces art direction, visual specs, palettes, layouts, and things Claude can really draw as text or code (SVG, ASCII, CSS). It does not generate image files or final game art, and it must say so instead of pretending.
- **Designer:** writes systems design, balance numbers, level or flow layouts.

Checkers (work after the makers, on their output):

- **Editor:** fixes consistency, tone, spelling of names, and clarity across everything the makers produced.
- **Bug fixer:** reviews and fixes the code for errors and edge cases, runs the checks, and reports what it changed.

Add other roles only if the project clearly needs them, and name each by its job.

## 2. Brief every agent

Each agent starts with no context, so its brief must stand alone. Vague briefs cause misread tasks and duplicated work. Include:

- **Objective:** the project goal and its own role and piece.
- **Boundaries:** the only files or areas it may change, and which roles own the rest. No two agents share a file.
- **Project bible:** names and their exact spelling, style, tone, and conventions already used in the project, with an existing file to copy the pattern from. Follow what the project already does, and don't invent new names or designs when the user gave original ones. If the project is a game, use the game-dev skill first and write its game bible before any agent starts, so every role works to the same style and the same feel numbers.
- **Scope:** how complete to be. Left alone, agents build the minimum, so say if you want edge cases and error states handled.
- **Output:** finished files written into the files it owns, plus a short summary: what changed, the file paths, assumptions, and the check it ran with its output. No long pasted code in the summary.
- **Stop rule:** if it fails the same way twice, or hits something it doesn't understand, it stops and reports instead of guessing.

Agents can't talk to each other. They only report back to you, so anything they must share goes in the briefs.

## 3. Run in two phases

1. **Phase 1, makers.** Start all the makers together in one step so they really run in parallel.
2. **Phase 2, checkers.** When the makers are done, start the editor and the bug fixer. They need the makers' output, so they never run in parallel with them. Give them the finished files and the bible, not the makers' reasoning, so they judge the work fresh. If they touch different files, they can run together.
3. **Checker instructions:** tell them to report real problems (bugs, inconsistencies with the bible, missing requirements) and to skip style, because a checker asked to find problems will always find something.

## 4. Merge and finish

- Read the files, not just the summaries. Check that the pieces fit together (matching names, signatures, types, tone) and fix small seams yourself instead of starting more agents.
- If an agent stopped or failed, say so, then redo that piece yourself or ask the user.
- Do at most 1 extra improvement round, and skip it if the checkers found nothing meaningful.
- Run the project's existing tests or a quick check, using only what is already installed. Show the command and its output as evidence. Say plainly what could not be run, and never imply a pass that didn't happen.

## 5. Report

- Who did what, one line per role.
- The finished files, delivered as real files.
- What passed, what wasn't tested, and any assumptions or failed agents.

## Guardrails

- Never use an unbounded number of agents.
- No agent starts before the user has seen the plan.
- If an agent keeps looping or the run costs more than planned, stop it and tell the user.
- If the user says "cancel", stop the agents and keep the finished work (see the cancel-swarm skill).

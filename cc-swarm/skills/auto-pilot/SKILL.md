---
name: auto-pilot
description: Use when the user says "auto-pilot", "autopilot", "continue the project", "resume" or "pick up where we left off". Works out what is done and next, does it, and asks when unclear.
---

# Auto-Pilot

Carry a project forward on its own. Read everything available about it, work out where it stands, run the next chunk of work with parallel agents, and stop to ask as soon as something genuinely can't be worked out. The point is to remove the "where were we?" step, not to guess.

## Before you start

- **No task:** if this skill was invoked with nothing to do, and neither the conversation nor the project files say what the task is, ask what it is and stop.
- **No sub-agent tool:** say so in one line, then do the pieces yourself, one at a time, in dependency order. Wherever this skill says "agent", that means one pass by you. Skip the agent-count question. A review pass is then a self-review, so call it that.
- **Question cap:** ask at most 5 questions in total before starting, counted across all Controlled Swarm skills in use, not 5 per skill. Assume defaults for the rest and state them.
- **Missing tools:** with no task-list tool, keep a short progress list in your replies. If the code can't be compiled or tested here (Unity code outside the editor, for example), do cross-reference checks: every referenced class, method, field, signature, file and asset name exists and matches. Report these as static checks, not as a compile or test pass.

## 1. Read before doing anything

Gather context from these places, in this order, and stop looking once the picture is clear:

1. **This conversation:** the goal, decisions already made, what was built, what was rejected, and what the user said they want next.
2. **Saved project notes:** if a memory or notes file for this project exists, read it.
3. **Files in the working directory:** read the code and conventions yourself instead of asking about them, and check what exists and what is half-finished.
4. **Anything the user pasted or attached.**

You can't search other past chats from here. If the project clearly continues from a conversation you can't see, say so and ask the user to paste the key parts. Don't fill the gap with guesses.

Don't require or update handoff files (such as HANDOFF.md) unless the user asks for them.

## 2. Say where things stand

Write a short status, five lines or fewer:

- **Goal:** what the project is.
- **Done:** what already exists.
- **Next:** the next chunk of work, and why it is next.
- **Assumptions:** anything you inferred, each in one line.

Keep progress in the task list, not in extra files.

If this is a new project and there is nothing to resume, ask questions in one batch (at most 5) until you could write a short spec of what is in, what is out, and what "done" means, then follow the controlled-swarm planning steps (split into independent pieces, ask the agent count).

## 3. Decide: go, or stop and ask

**Go** if the next chunk is clear and every open question has a sensible default. Mention each default in the status and start.

**Stop and ask** if any of these is true:

- Two plausible readings of the goal would lead to different results.
- The notes and the conversation contradict each other.
- A needed file, class, name or decision is missing and can't be recovered from what you have.
- The next step would delete, overwrite or rename something that can't be undone.
- An agent hits a question only the user can answer.

Only ask about decisions and preferences. Never ask something the files can answer. When stopping, ask everything in one batch: at most 5 numbered questions, each saying what you assumed if the user doesn't care. Then wait. Don't start agents "in the meantime" on the parts you were unsure about.

## 4. Run the team

- **Worth it?** If the next chunk is one piece, or pieces that depend on each other, don't use agents: do it yourself and say so. Agents pay off only for independent pieces.
- **Cap:** use 3 agents unless the user named a number, and never more than 5. Say the number in the status, because cost grows with it.
- **Split:** give each agent its own piece and its own files, with no overlap. Pieces that depend on each other run one after the other, not in parallel.
- **Brief:** each agent starts with no context, so its brief stands alone: the goal and its piece, the files it may touch and what is off limits, the project's naming and style rules with an existing file to copy the pattern from (keep exact name spellings), how complete to be (agents build the minimum unless told to handle edge cases and error states), what to return (finished files in its own files plus a short summary with paths, assumptions, and the check it ran with its output), a pass/fail check, and a stop rule: if it fails the same way twice, or hits something it doesn't understand, it stops and reports instead of guessing.
- **Games:** if the project is a game, use the game-dev skill. Make sure a game bible exists (write it first if not) and give it to every agent, so they don't drift into separate styles.
- **Start together:** launch all parallel agents in one step.

## 5. Handle stops

When an agent reports it is stuck or confused:

1. Let the other agents finish.
2. Collect all the open questions into one batch.
3. Ask the user once, then continue only the blocked pieces, resuming from the finished work instead of starting over.

## 6. Merge, check, report

- Read the agents' files, combine the results, fix mismatches between pieces yourself, and don't start new agents just to glue things together.
- Optionally use one fresh reviewer agent that hasn't seen the work, checking against the goal and told to report real problems and skip style.
- Run the project's existing tests or a quick check using only what is already installed. Show the command and its output as evidence, not just "all tests pass". Say plainly what could not be run, and never imply a pass that didn't happen.
- Report in a few lines: what was done, the finished files, what's next, and any open questions. Return real files, ready to hand on.
- Then stop. Offer to continue with the next chunk, and don't roll straight into it unasked.

## Guardrails

- Never act on a guess about something that changes the result. Ask.
- Never exceed 5 agents, and never use an unbounded number.
- Never delete or overwrite the user's files without asking.
- If an agent keeps looping or the run costs more than the status said, stop it and tell the user.
- If the user says "cancel", stop everything and keep finished work (see the cancel-swarm skill).

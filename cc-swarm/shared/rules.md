# Shared rules

Every skill in this plugin follows these.

## Starting
- **No task:** if there is nothing to do, and neither the conversation nor the project says what the task is, ask and stop.
- **Question cap:** at most 5 questions before starting, in one batch, counted across all skills in use. Never ask what the files can answer. State the defaults you assumed.
- **Fast path:** if the user already said to just go, or gave an agent count, don't ask again. Show the plan and start. Irreversible actions (delete, overwrite, force-push, publish) still need a yes.
- **Ask once:** put the agent count and the go-ahead in the same message.

## Agents
- **No sub-agent tool:** say so in one line and do the pieces yourself in dependency order. "Agent" then means one pass by you, and a review is a self-review, so call it that.
- Never more than 5 agents at once. No two agents edit the same file.
- **Before launching:** if the project is a git repo, run `git status`. With uncommitted work, save a checkpoint first (checkpoint skill), so a bad run can be undone.
- **Briefs stand alone:** goal, this agent's piece, files it owns, what is off limits, conventions with an example file, how complete to be, the pass/fail check, and what to report (changes, paths, assumptions, check output).
- **Stop rule, in every brief:** after the same failure twice, or on something it doesn't understand, the agent stops and reports.

## Checking and reporting
- Read the changed files, not just the summaries.
- Run checks with what is already installed. Show the command and its output.
- If something can't run here (engine editor, device, external service), check references statically and call it a static check. "Not tested" is a valid answer.

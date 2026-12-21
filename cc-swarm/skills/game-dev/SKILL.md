---
name: game-dev
description: Use for games: game feel, juice, a game bible, or several agents building code, art, writing or design that must feel like one game. Writes a short bible first so work does not drift.
---

# Game Dev

Games fall apart when parallel agents each invent their own style: one writes a grim story, another picks bright cartoon colors, and the player controller feels floaty next to heavy combat. This skill stops that by writing one short **game bible** before any agent starts, and by giving every agent the same game feel rules.

## Before you start

- **No task:** if this skill was invoked with nothing to do, and neither the conversation nor the project files say what the task is, ask what it is and stop.
- **No sub-agent tool:** say so in one line, then do the pieces yourself, one at a time, in dependency order. Wherever this skill says "agent", that means one pass by you. Skip the agent-count question. A review pass is then a self-review, so call it that.
- **Question cap:** ask at most 5 questions in total before starting, counted across all Controlled Swarm skills in use, not 5 per skill. Assume defaults for the rest and state them.
- **Missing tools:** with no task-list tool, keep a short progress list in your replies. If the code can't be compiled or tested here (Unity code outside the editor, for example), do cross-reference checks: every referenced class, method, field, signature, file and asset name exists and matches. Report these as static checks, not as a compile or test pass.

## 1. Write the game bible first (no agents yet)

Build it from what the user already said, the project's files, and saved notes. Keep it to one page. Mark anything you had to guess as an assumption, and ask the user about the items that would change the result (one batch, at most 5 questions).

The bible holds:

- **Pillars:** the 3 things the game must be (for example "tight, responsive movement", "a lonely, mysterious world", "fair but hard combat").
- **Genre and references:** what it is inspired by, with the rule that names, designs and assets must be original if the user said so. Take inspiration from feel and structure, never copy names, characters or art.
- **Art direction:** palette (named colors or hex), line weight and shading, resolution or pixel scale, lighting mood, and what the world looks like in a sentence.
- **Tone and voice:** how text sounds (formal, wry, sparse), plus how long dialogue and item text should be.
- **Names:** every character, place, ability and term with its exact spelling. Agents copy these and never invent variants.
- **Feel numbers:** the values in section 2, filled in for this game.
- **Tech:** engine and version, language, the folder layout, and naming conventions the project already uses.

Save it as a file in the project (for example GAME_BIBLE.md) so every agent reads the same copy. Don't create handoff files unless the user asks.

## 2. Game feel rules

Feel comes from many small, consistent details. Tell the agents to treat these as defaults to tune, not as fixed numbers.

**Controls**
- Input is read every frame and never dropped. Add a short **input buffer** (a jump or attack pressed just before it becomes possible still happens) and **coyote time** (a jump is still allowed a few frames after leaving a ledge).
- Movement should accelerate and decelerate on purpose, with separate values for ground and air. Jump height should depend on how long the button is held.
- Responsiveness beats realism: if realism makes the controls feel worse, drop the realism.

**Combat and impact**
- Every attack has **anticipation (startup), active and recovery** phases. Hits need a clear telegraph so the player can read them.
- Landing a hit should feel like something: a brief **hit stop** (a very short freeze), **knockback**, a **flash or shake**, and a sound. Missing should feel different from hitting.
- Taking damage has clear feedback and a short window of invulnerability so the player can't be chain-hit.

**Camera and visuals**
- The camera follows smoothly, leads slightly in the direction of movement, and shakes only for meaningful events, with the strength scaled to the event.
- Use squash and stretch, particles and animation for jumps, landings and impacts, but keep the amounts consistent across the game.

**Audio**
- Every important action has a sound, with the same family of sounds for similar actions. Music and ambience match the mood set in the bible.

**Metroidvania, if relevant**
- An interconnected map, abilities that unlock new areas, shortcuts that connect back to earlier places, and save points placed before hard sections. Gating should be readable: the player sees a blocked path before they get the ability to pass it.

**Engine rules**
- Follow the project's engine and version. Use the current APIs for that version, and don't mix old and new input or physics systems. In engines with separate update loops, read input in the per-frame loop and apply physics in the physics loop.

## 3. One source of truth for numbers

Feel numbers (move speed, jump force, coyote time, attack frames, hit stop time, shake strength, i-frame time) live in **one config or data file**, not scattered through scripts. Use the engine's natural form: in **Unity, a ScriptableObject** asset (for example `FeelSettings`), not a text config file. Every agent reads from it and never hardcodes its own values. This is what keeps the scripter's controller, the designer's balance and the artist's animation timing in agreement, and it lets the user tune the whole game's feel in one place.

## 4. Brief every agent

Each agent's brief includes:

- The game bible (or the path to it) and the instruction to follow it exactly.
- The feel numbers file and the rule against hardcoding values.
- Its role's job (scripter, content writer, creative artist, designer, editor, bug fixer) and its own files.
- The honesty rule: Claude can't generate final art or audio files. The creative artist delivers art direction, specs, palettes, and things that can be drawn in code (SVG, shaders, particle settings), and says so plainly.

## 5. Check for style drift

After the agents finish, check the merged result against the bible before anything else:

- Names are spelled exactly as in the bible.
- Text matches the tone and the length limits.
- Art specs use the palette and scale from the bible.
- Code reads feel numbers from the config, with no hardcoded copies.
- Mechanics match the pillars (nothing that fights the intended feel).

Fix mismatches yourself, and report anything you couldn't reconcile. Use the project's build or compile step and any existing tests as the pass/fail check, and show the command and its output as evidence. Say plainly what could not be tested, because feel can only be judged by playing. Tell the user which numbers are the first to tune when they playtest.

## Guardrails

- No agent starts before the game bible exists.
- Never copy another game's names, characters, designs or assets.
- Don't claim something "feels good". Say what it is built to feel like, and that only playtesting confirms it.

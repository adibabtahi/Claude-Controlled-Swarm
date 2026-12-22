---
name: spec
description: Use when the user says "spec", "plan this first", "what should we build", or brings a big or vague idea before any code. Turns it into a short spec with testable done criteria and an ordered task list.
---

# Spec

Follow `../../shared/rules.md`. Write no code in this skill.

1. Read the existing project before asking anything.
2. Ask only about choices that change what gets built.
3. Write at most one page:
   - **Goal:** one or two lines.
   - **In / Out:** what is included, and what is deliberately left out.
   - **Done when:** checks someone can run or observe.
   - **Risks:** the parts most likely to go wrong, and the cheapest way to test each early.
   - **Tasks:** in order, each with its files and check. Mark which can run in parallel.
4. Put the riskiest unknown first and the smallest working version before extras.
5. Save it as SPEC.md only if the user wants a file. Ask whether to build it now.

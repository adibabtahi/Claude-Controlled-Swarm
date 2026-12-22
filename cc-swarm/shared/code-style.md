# Code style

**Match the project first.** These apply to new projects and to gaps.

## Structure
- One module, one job. Split a file when it holds unrelated things, not at a fixed length.
- Keep input, game rules and presentation apart, so effects can change without touching rules.
- Tuning numbers live in one config. No unexplained numbers in logic.
- Systems talk through small interfaces or events, not by reaching into each other. Avoid global state.

## Naming and layout
- Luau: `PascalCase` modules and types, `camelCase` variables and functions, `UPPER_CASE` constants, `--!strict` in new files.
- C#: `PascalCase` types and methods, `_camelCase` private fields.
- GDScript: `snake_case`, with `PascalCase` classes.
- Booleans read as questions (`isGrounded`). Functions start with a verb.

## Writing
- Early returns over deep nesting. Small functions with clear inputs and outputs.
- Comments explain why, not what. No leftover commented-out code.
- Validate at boundaries (network, saved data, user input). Don't wrap everything in error handling.
- Every connection, loop and instance created has a clear owner that cleans it up.
- Build what was asked. No frameworks or options for needs nobody has.

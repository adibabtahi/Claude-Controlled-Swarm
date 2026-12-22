---
name: studio-plugin
description: Use when building, changing or reviewing a Roblox Studio plugin (toolbar, DockWidget, editor tool), including undo, themes, selection or plugin UI bugs. Not for in-game scripts or agent roles.
---

# Studio Plugin

Follow `../../shared/rules.md` and `../../shared/code-style.md`.

## Check every time
- **Undo:** each user action that edits the place is one step, using `ChangeHistoryService:TryBeginRecording` and `FinishRecording`. Handle a nil recording id, and cancel on error.
- **Cleanup:** on `plugin.Unloading` and on widget close, disconnect events, cancel threads and remove preview parts, highlights and adornments.
- **Reload:** installing a new version must not leave duplicate toolbars, widgets or connections.
- **Selection:** handle nothing selected, the wrong class, several objects, locked parts and objects deleted mid-operation.
- **Theme:** take colors from `settings().Studio.Theme` and update on `ThemeChanged`.
- **Widget:** set a minimum size, scroll long content, and test narrow and wide docking.
- **Large work:** split long loops with `task.wait` or time budgets, show progress, and allow cancel.
- **Play mode:** decide what the plugin does while the game runs, using `RunService`.
- **Saved settings:** `plugin:SetSetting` values may be missing or from an older version. Validate them.

## Finish
State which checks were static, then give a short list to try in Studio: do the action, undo, redo, switch theme, resize, reload the plugin.

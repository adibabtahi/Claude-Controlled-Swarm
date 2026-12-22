# Engine checks

## Roblox (Luau)
- The server decides currency, damage, inventory and purchases. Validate and rate-limit every RemoteEvent.
- Feel numbers go in one ModuleScript in ReplicatedStorage. Server limits read the same values.
- Disconnect connections and clean up per player. Use `task.wait`, `task.spawn` and `task.delay`.
- Wrap DataStore calls in `pcall` with retries, and save on leave and in `BindToClose`.
- Test with a multi-client playtest.

## Unity (C#)
- Read input in `Update`, apply physics in `FixedUpdate`. Feel numbers go in a ScriptableObject.
- Unsubscribe events in `OnDisable`. Don't allocate or call `Find` every frame.

## Godot
- Read input in `_input` or `_process`, apply movement in `_physics_process`. Feel numbers go in a Resource.
- Check signal names and node paths against the scene files.

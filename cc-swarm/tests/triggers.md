# Trigger tests

Run each prompt in a fresh session and note which skill loads.

| Prompt | Expected |
|---|---|
| swarm this refactor across the modules | controlled-swarm |
| studio: build a shop with a writer and a scripter | studio |
| continue the project | auto-pilot |
| make the jump feel better | game-dev |
| my plugin's undo removes two actions at once | studio-plugin or bug-hunt |
| add a dock widget to my Studio plugin | studio-plugin |
| I have a vague idea for a farming game, plan it first | spec |
| this throws "attempt to index nil" | bug-hunt |
| look over my diff | review-changes |
| is this ready to publish? | ship-check |
| save point before we change things | checkpoint |
| stop the agents | cancel-swarm |
| write notes so I can continue tomorrow | handoff |
| explain this codebase | map-project |
| what is a RemoteEvent? | none |

# Direction

Settle this before building. **The project's existing choices and the user's words override every default here.** Write the result into the game bible.

## Pick one of each
| Area | Choices | Default |
|---|---|---|
| Feel | snappy, weighty, floaty, precise | snappy |
| Look | low-poly, cartoon, pixel, realistic, toon-shaded | what the project already uses, else low-poly |
| Mood | cozy, tense, mysterious, comedic | ask: it changes everything |
| Pace | calm, steady, frantic | steady |

## Feel starting points (tune by playtest)
| | Snappy | Weighty | Floaty | Precise |
|---|---|---|---|---|
| Time to full speed | 0.08 s | 0.25 s | 0.3 s | 0.03 s |
| Coyote time | 0.1 s | 0.08 s | 0.15 s | 0.08 s |
| Input buffer | 0.12 s | 0.15 s | 0.12 s | 0.1 s |
| Hit stop | 0.05 s | 0.1 s | 0.04 s | 0.03 s |
| Camera shake | light | heavy, rare | soft | minimal |

## UI and motion
- One accent color, one font family, one spacing scale.
- Every button has hover, pressed and disabled states.
- UI tweens about 0.1 to 0.25 s. Motion never delays input.

## Feedback per important action
Visual, sound and camera or UI response, sized to the event. Small actions get small effects.

## Before building
State the direction in three lines, for example "snappy, toon-shaded, mysterious", plus what it rules out.

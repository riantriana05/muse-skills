# Glitch cut

RGB channel split, horizontal slice displacement and block corruption on a hard cut.

[![Storyboard of the rocket story in the Glitch cut look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/glitch-cut.mp4)

**[Watch the 24 second example](../../../showcase/rocket/glitch-cut.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas post-process |
| Cost | free, local |

**Use it when:** Transitions and shock moments, used briefly.
**Skip it when:** Anything sustained longer than about 12 frames.

## The idea

Broadcast interruption. The message is so loud that the signal breaks each time it changes.

## Art direction

| Colour | Use |
|---|---|
| `#0b0b0c` | black |
| `#f4f2ec` | white |
| `#e4ff1a` | acid yellow |
| `#ff2a2a` | red |

- **Type:** Arial Black stretched to the frame width, up to 1.8 times as tall as wide.
- **Light:** None, flat fields.
- **Material:** Hard vector shapes without texture; corruption uses copies of the frame itself.
- **Camera:** A slow 2 % push inside each beat. Every bigger change of scale happens on a cut.
- **Transition:** Nine frames: red and blue shift 10 px, 7 to 16 slices shift by up to 90 px, 24 px blocks are copied, up to four colour bars.
- **Sound:** Pulse bed at 128 bpm, noise burst and square blip on every cut.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Yellow field, black silhouette; cut to a gigantic nose with a ? in the window | ORBIT fills the width | Two fixed sizes |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | White field, black tanks filling; cut to a red field that covers 90% of the frame | 90%, FUEL + OXYGEN below, ROCKET in the black rest | Two fixed sizes |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Engine from very close, three wedges of flame; cut to yellow with the small rocket | DOWN inside the flame, then UP at the left | Tear at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | White field with a red arc; cut to a red field | The silhouette turns, then SIDEWAYS over speed bars | Two fixed sizes |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Yellow; tear; field split diagonally; cut to black | EMPTY on the dead half, LIGHTER under the climbing half | Tear at separation |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Red field with a huge black Earth; cut to a yellow ring diagram | The counter runs, then 7.8 KM/S stands still | Two fixed sizes |

## The look, as rules

- 10 px channel offset.
- Slices under 90 px offset.
- A few coloured bars.

## How it moves

Run for 6 to 12 frames at a cut, with random slices re-seeded per frame.

## Pitfalls

- A glitch on every frame is noise. Keep the picture clean between cuts, then the tear has weight.
- Unseeded random slices make each render different. Seed them with the frame number.
- Full-screen flashing at high contrast can trigger seizures. Keep bursts under 0.3 s and away from a steady rhythm.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/glitch-cut&play`
- **Render it again:** `node scripts/render-story.mjs glitch-cut --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Glitch cut* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Glitch cut" look from reel-skills.
Read styles/ui-type-abstract/glitch-cut/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Broadcast interruption. The message is so loud that the signal breaks each time it changes. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0b0b0c black, #f4f2ec white, #e4ff1a acid yellow, #ff2a2a red.
Type: Arial Black stretched to the frame width, up to 1.8 times as tall as wide.
Light: None, flat fields.
Material: Hard vector shapes without texture; corruption uses copies of the frame itself.
Camera: A slow 2 % push inside each beat. Every bigger change of scale happens on a cut.
Transition: Nine frames: red and blue shift 10 px, 7 to 16 slices shift by up to 90 px, 24 px blocks are copied, up to four colour bars.
Sound: Pulse bed at 128 bpm, noise burst and square blip on every cut.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: glitch

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

---
name: reel-skills-glitch-cut
description: Glitch cut look for vertical (9:16) video. RGB channel split, horizontal slice displacement and block corruption on a hard cut. Good for: Transitions and shock moments, used briefly. Not for: Anything sustained longer than about 12 frames.
---

# Glitch cut

RGB channel split, horizontal slice displacement and block corruption on a hard cut.

- **Use it when:** Transitions and shock moments, used briefly.
- **Skip it when:** Anything sustained longer than about 12 frames.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- 10 px channel offset.
- Slices under 90 px offset.
- A few coloured bars.

## How it moves
Run for 6 to 12 frames at a cut, with random slices re-seeded per frame.

## How the example tells a story in this look
Idea: Broadcast interruption. The message is so loud that the signal breaks each time it changes.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Yellow field, black silhouette; cut to a gigantic nose with a ? in the window | ORBIT fills the width | Two fixed sizes |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | White field, black tanks filling; cut to a red field that covers 90% of the frame | 90%, FUEL + OXYGEN below, ROCKET in the black rest | Two fixed sizes |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Engine from very close, three wedges of flame; cut to yellow with the small rocket | DOWN inside the flame, then UP at the left | Tear at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | White field with a red arc; cut to a red field | The silhouette turns, then SIDEWAYS over speed bars | Two fixed sizes |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Yellow; tear; field split diagonally; cut to black | EMPTY on the dead half, LIGHTER under the climbing half | Tear at separation |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Red field with a huge black Earth; cut to a yellow ring diagram | The counter runs, then 7.8 KM/S stands still | Two fixed sizes |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas post-process.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- A glitch on every frame is noise. Keep the picture clean between cuts, then the tear has weight.
- Unseeded random slices make each render different. Seed them with the frame number.
- Full-screen flashing at high contrast can trigger seizures. Keep bursts under 0.3 s and away from a steady rhythm.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

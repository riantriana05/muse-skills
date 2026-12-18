---
name: reel-skills-crt-matrix
description: CRT matrix green look for vertical (9:16) video. Digital rain behind, the subject built of bright characters, phosphor glow, scanlines. Good for: Hacking, code, systems, "behind the screen". Not for: Friendly consumer topics.
---

# CRT matrix green

Digital rain behind, the subject built of bright characters, phosphor glow, scanlines.

- **Use it when:** Hacking, code, systems, "behind the screen".
- **Skip it when:** Friendly consumer topics.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#010703` | glass |
| `#08521c` | far rain |
| `#109a36` | rain |
| `#2fe362` | picture |
| `#a8ffbf` | bright edge |
| `#eafff0` | key words |

- **Type:** Consolas 14 px cells with half-width katakana and digits. Caption in the same face, 44 px, in a thin frame.
- **Light:** Phosphor: bright cells bloom by 10 px, the upper part of the screen is slightly darker, one roll bar passes every 3 s.
- **Material:** Curved glass with rounded corners, scanlines at 4 px, 1 px of horizontal jitter.
- **Camera:** Locked, the monitor is the world.
- **Transition:** Signal loss for 0.26 s.
- **Sound:** Synth bed at 90 bpm, key clicks when characters lock.

## The look (keep these in every scene, not only the first)
- Only green on near-black.
- Monospace, 14 to 16 px.
- Scanlines plus a curved vignette.

## How it moves
Columns fall at different speeds; the subject characters flicker on a 3-frame loop.

## How the example tells a story in this look
Idea: The terminal has been raining for years. Tonight the rain forms a picture.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket and a question mark out of characters on one ground line | Rain slows where the rocket is and locks from the top down | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Larger rocket, 90%, ten blocks | Blocks and tanks light up together | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Cloud masks left and right | Two arrows form, characters fall faster inside the flame | Roll bar jump at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Curved horizon of dense digits | The silhouette leans over a dotted path, three chevrons run right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Empty rain | The mask splits; characters of the lower part decay to dark green | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with continents as dark gaps, dotted ring | The capsule travels round, the number locks digit by digit | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas text grid.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Use bold and glow, or it disappears on phone.
- Keep the rain dimmer than the subject.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

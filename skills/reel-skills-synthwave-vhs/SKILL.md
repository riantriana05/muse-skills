---
name: reel-skills-synthwave-vhs
description: Synthwave + VHS look for vertical (9:16) video. Striped sun, neon grid floor, silhouettes, scanlines, colour fringing and tape noise. Good for: Music, hype, 80s topics. Not for: Detailed information.
---

# Synthwave + VHS

Striped sun, neon grid floor, silhouettes, scanlines, colour fringing and tape noise.

- **Use it when:** Music, hype, 80s topics.
- **Skip it when:** Detailed information.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#0d0430` | sky top |
| `#7a2bd6` | violet |
| `#ff2fa8` | grid and left rim |
| `#2ff3ff` | right rim and accent |
| `#ffe14d` | sun top |
| `#ff8a3c` | sun bottom |

- **Type:** Heavy italic chrome titles with a horizon line in the letters. Captions in capitals, 44 px, glow in pink.
- **Light:** The sun is behind everything, so the hull is nearly black with a pink rim on the left and a cyan rim on the right.
- **Material:** Neon lines with a 12 px glow, then the tape: 4 px colour split, scanlines, noise strip at the bottom, tracking band every 4 s.
- **Camera:** Grid scrolls toward the viewer at constant speed, the camera stays.
- **Transition:** Tape glitch, 0.3 s.
- **Sound:** Synth bed at 100 bpm with an arpeggio, tape hiss, sparkle on titles.

## The look (keep these in every scene, not only the first)
- Purple to pink sky, yellow to magenta sun with horizontal cuts.
- Magenta grid with glow.
- Cyan accent text.
- 4 px RGB offset and scanlines.

## How it moves
The grid scrolls toward the camera at a constant speed. Add a tracking band that crosses every 4 s.

## How the example tells a story in this look
Idea: The launch as the opening titles of a 1986 TV series recorded off air.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Striped sun dead centre, rocket in front of it, wire mountains | Grid runs, ORBIT? title flies in | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Dark grid room, rocket open, tanks in cyan and pink | An 18-bar meter climbs to 90% from cyan through orange to pink | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Sun and grid again | Rings of light run across the floor from the engine, rim light flickers | Shake, tracking error |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sun low at the right | A cyan line follows the rocket, SIDEWAYS slides through the frame | Grid turns with the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Starfield | DROP IT title, the lower silhouette loses its rim light and falls | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wireframe globe, small sun behind it | Yellow ring fills behind the capsule, 7.8 KM/S in chrome | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas + per-channel offset post-process.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Colour fringing hurts small text; apply it before the text layer.
- Keep contrast high.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

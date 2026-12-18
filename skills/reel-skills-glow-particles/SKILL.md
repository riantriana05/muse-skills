---
name: reel-skills-glow-particles
description: Glow particles look for vertical (9:16) video. Thousands of additive points that form the subject, with a spiral tail and bloom. Good for: Science, energy, galaxy and atom topics. Not for: Anything that needs crisp edges.
---

# Glow particles

Thousands of additive points that form the subject, with a spiral tail and bloom.

- **Use it when:** Science, energy, galaxy and atom topics.
- **Skip it when:** Anything that needs crisp edges.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#04050f` | space |
| `#e8f6ff` | hull points |
| `#ff9a3d` | fuel, nose, fins |
| `#3ad0ff` | oxygen and land |
| `#4a5cff` | dust and sea |

- **Type:** Segoe UI Light for single words, bold 48 px captions.
- **Light:** Additive: where points overlap, it gets bright. A faint blue glow in the middle of the frame.
- **Material:** Soft dots of 2 to 8 px with a white core, each twinkling at its own rate.
- **Camera:** The body turns at 30 degrees per second, the frame is fixed.
- **Transition:** Cross-fade of 0.35 s; the points carry the move.
- **Sound:** Synth bed at 88 bpm, sparkles as points settle.

## The look (keep these in every scene, not only the first)
- Additive blending on near-black.
- 2 to 3 palette colours, colour means something (fuel, oxygen, structure).
- Keep every point alive through the whole film and move it to its next job instead of fading sets in and out.
- Blur pass for the bloom.
- Use a seed per point so the render is repeatable.

## How it moves
Particles drift into place from random positions over 40 frames, then shimmer.

## How the example tells a story in this look
Idea: Nothing is ever added or removed. The same points are dust, rocket, fuel, exhaust and planet.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | A slowly turning dust disc | Points fly home over 40 frames and the rocket stands there, orbit? | Body turns |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Hull points thin out | Nine tenths of all points stream from both sides into two tanks, oxygen and fuel, 90% | Slow push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over an invisible floor | Half of the points pour out of the engine and spread on the floor, down and up | Rocket rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Dark space | Exhaust points stay behind as a twisting ribbon, sideways | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Rocket on a diagonal | The lower half dissolves into blue dust and sinks, the upper one burns on | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Points settle as continents and sea | One ninth becomes the ring, the capsule runs on it | Earth turns |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: Three.js points or Canvas additive blending.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Seed the particles or each render will differ.
- Do not exceed ~15k particles for previews.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-shape-morph
description: Shape morph look for vertical (9:16) video. One shape turns into the next; the trail shows the in-between states. Good for: Transformations: idea → product, stage 1 → stage 2. Not for: Literal, detailed subjects.
---

# Shape morph

One shape turns into the next; the trail shows the in-between states.

- **Use it when:** Transformations: idea → product, stage 1 → stage 2.
- **Skip it when:** Literal, detailed subjects.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#2a1458` | to #6a2a8c question |
| `#12305e` | to #1f6f8f tanks |
| `#5a1638` | to #b2472f fire |
| `#1a2468` | to #7a3fa8 turn |
| `#3a1250` | to #c03a6a staging |
| `#ffffff` | the shape |

- **Type:** Segoe UI bold, 47 px captions, 96 px number inside the shape.
- **Light:** The shape glows: a 30 px halo in the accent colour and a vertical white-to-tint gradient.
- **Material:** Soft light on a deep radial gradient. Trails are 8 to 12 thin outlines of earlier states.
- **Camera:** Fixed view with a slow 2 % push per beat. Step dots at the bottom show the chapter.
- **Transition:** None for the shape. Only the background colour cross-fades in 0.24 s.
- **Sound:** Lo-fi bed at 96 bpm, a sparkle at the end of each morph.

## The look (keep these in every scene, not only the first)
- Soft gradient background, one glowing shape in focus.
- Resample every shape to the same number of points (160 here) and start them at the same corner, or the morph twists.
- One transformation per sentence. A longer chain is fine as long as each stop holds for at least one second.
- Step dots at the bottom show progress.

## How it moves
Morph over 18 to 24 frames with an ease-in-out. Colour shifts in the same time.

## How the example tells a story in this look
Idea: One shape, many answers. Each sentence is the next thing the same outline can become.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | A dot in a violet field | The dot stretches into a rocket from the bottom up, window and bands fade in | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Teal field | The rocket swells into a rounded tank, two liquids rise in it, 90% in the middle | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red-brown field | The tank narrows back to the rocket, flame and round glows appear, two thin arrows | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Violet-blue field | The rocket rises, bends and flattens into a wide arrow; its earlier outlines stay as a ribbon | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Magenta field | The arrow returns to a rocket that splits in two outlines, the lower one fades with a trail | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Blue field | The lower piece curls into a circle and becomes the Earth, the upper one orbits with a trail | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; GSAP MorphSVG or manual path interpolation.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Paths need the same point count to morph cleanly.
- Do not morph text.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

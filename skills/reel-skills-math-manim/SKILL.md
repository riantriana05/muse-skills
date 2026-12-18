---
name: reel-skills-math-manim
description: Math lecture look for vertical (9:16) video. Equation, curve and construction lines drawn like a short proof. Good for: Physics, finance maths, short proofs, anything with a formula behind it. Not for: Audiences who skim past formulas, unless the formula is the hook.
---

# Math lecture

Equation, curve and construction lines drawn like a short proof.

- **Use it when:** Physics, finance maths, short proofs, anything with a formula behind it.
- **Skip it when:** Audiences who skim past formulas, unless the formula is the hook.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#101114` | board |
| `#f2f2ee` | ink |
| `#f5c542` | mass |
| `#58c4dd` | velocity |
| `#83c167` | thrust |
| `#fc6255` | gas and gravity |

- **Type:** Cambria italic for variables, 52 to 84 px, subscripts at 45%.
- **Light:** No light source. Thin coloured strokes on near black, the way a lecture animation looks.
- **Material:** Thin outlines, 3 to 6 px, drawn on by length.
- **Camera:** Fixed view of the board with a slow 2 % push per beat.
- **Transition:** Crossfade, 0.4 s.
- **Sound:** Quiet lo-fi at 78 bpm, soft boom at ignition.

## The look (keep these in every scene, not only the first)
- Near-black background, serif for maths, one colour per concept.
- Dashed construction lines, small point labels.
- Never more than one equation on screen.

## How it moves
Write the axes, Create the curve, then highlight terms of the equation in colour as the narration says them.

## How the example tells a story in this look
Idea: A lecture that derives the story. Each quantity keeps one colour for the whole video.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Axes x and h, rocket outline at the origin | Outline draws itself, dashed line h = ?, then v = ? | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket left, fraction right | Fuel mass over total mass, value counts to 0.90 and gets a box | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Vertical axis through the rocket | Two equal vectors grow in opposite directions, the equation writes itself on top | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Arc in the first quadrant | Velocity splits into two components that trade length as theta grows | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Rocket on its side above a mass-time graph | The graph steps down at the red dot, a = F / m gets one arrow up and one down | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth as a thin circle inside a dashed orbit | Tangent v and inward g turn with the stage, v lands on 7.8 km/s | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: Manim; HyperFrames + KaTeX.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Colour-code once and keep it for the whole video.
- Big text only. A phone is not a whiteboard.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

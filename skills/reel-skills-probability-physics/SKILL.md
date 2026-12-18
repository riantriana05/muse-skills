---
name: reel-skills-probability-physics
description: Probability & physics sim look for vertical (9:16) video. Thousands of simulated paths fan out and the pile becomes the distribution. Good for: Risk, randomness, "what are the odds" topics. Not for: Anything that needs one exact number.
---

# Probability & physics sim

Thousands of simulated paths fan out and the pile becomes the distribution.

- **Use it when:** Risk, randomness, "what are the odds" topics.
- **Skip it when:** Anything that needs one exact number.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#07070d` | void |
| `#5a96ff` | ordinary runs |
| `#ffc04d` | the run that matters |
| `#4fc3ff` | oxygen |
| `#ff6b57` | nose and fins |
| `#6a7090` | notes |

- **Type:** Consolas, small notes top left, caption 43 px.
- **Light:** Additive blending: density is brightness.
- **Material:** 2 to 4 px square points and 2 px translucent lines.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Crossfade, 0.36 s.
- **Sound:** Pulse at 108 bpm, sparkle at 90%.

## The look (keep these in every scene, not only the first)
- Dark background, translucent paths with additive blending.
- One highlighted path in a warm colour.
- End on the histogram, not on the chaos.

## How it moves
Fixed-step simulation, drawn with motion trails. Slow the clock when the pile starts to form.

## How the example tells a story in this look
Idea: Nothing is drawn, everything is counted. The rocket is a cloud of points and the answer appears as the one run that does not fall back.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Scattered points over a dotted floor | 2600 points fall into place as the rocket | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Point rocket left, 10 x 10 grid right | Dots drop into the grid until 90 are coloured, the tanks inside light with them | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over a floor line | 2200 gas particles spray down and scatter off the ground, equal arrows up and down | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | One launch point at the lower left | 160 trajectories with different lean fan out, one yellow path carries the rocket | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Point cloud on a diagonal, two meters below | The lower half loses its shape and drifts off, the acceleration meter climbs | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with 260 shots from one mountain | Slow ones fall back and stack up in the histogram, one closes a circle and gets the last bar | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: Three.js + Rapier or matter.js; plain Canvas particles.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Seed the random generator and use a fixed timestep, or every render differs.
- Cap path count so previews stay fast.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-data-3d
description: Data in 3D look for vertical (9:16) video. Extruded bars or stacks in perspective with a slow camera drift. Good for: Comparing a handful of magnitudes when you want a premium, tactile feel. Not for: Precise reading of small differences. Perspective distorts comparison.
---

# Data in 3D

Extruded bars or stacks in perspective with a slow camera drift.

- **Use it when:** Comparing a handful of magnitudes when you want a premium, tactile feel.
- **Skip it when:** Precise reading of small differences. Perspective distorts comparison.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#e9e4f5` | floor |
| `#ff7a59` | height |
| `#5b6cff` | speed |
| `#22c3a6` | weight after staging |
| `#2b2250` | ink and weight before staging |
| `#5fc6ff` | oxygen |
| `#ffa23f` | fuel |

- **Type:** Bahnschrift bold, value labels stand on top of their bar and face the camera.
- **Light:** One warm sun from the upper left with a soft shadow, strong lavender sky fill.
- **Material:** Matte painted wood, roughness 0.75, no textures.
- **Camera:** 34 degree lens, 30 units away, drifts about 6 degrees per beat.
- **Transition:** Pages rise, 0.4 s.
- **Sound:** Pulse at 100 bpm, pops as bars land, coin at 90%.

## The look (keep these in every scene, not only the first)
- Low camera angle, small field of view.
- Value labels sit on top of each bar, facing the camera.
- One light, one soft shadow plane.
- Flat bar colours, no textures.

## How it moves
Bars grow from zero with a staggered ease-out. The camera drifts about 6 degrees across the shot, never more.

## How the example tells a story in this look
Idea: A museum model of the numbers. Bars are objects with weight and shadow, and the rocket interacts with them.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty chart floor, rocket on the first slot, a translucent blue plate marks 200 km | Plate fades in with its label | Drifts left to right |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket left with open tanks, tower of slabs right | Nine blue and orange slabs drop and stack with the tank level, one pale slab lands last as the remaining 10% | Drifts |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket centre on a single slot | The bar grows out of the floor and lifts the rocket, height counts in km | Drifts, small shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two rows of bars, orange height in front, blue speed behind | Bars grow in a wave while the rocket leans over their tops | Drifts |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Weight bars step down left to right | A dark block breaks off at the fourth bar and tumbles to the floor while the stages part above | Drifts the other way |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | White and blue globe with 48 bars around its waist | Bars grow outward with speed, the upper stage circles outside them | Locked, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (in HyperFrames); Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Keep labels as 2D overlays so they stay crisp.
- Do not rotate the camera past 10 degrees or the bars stop being comparable.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

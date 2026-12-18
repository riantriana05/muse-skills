---
name: reel-skills-terrain-flyover
description: Terrain flyover look for vertical (9:16) video. A big gradient sky with a sun disc, layered fog ridges in atmospheric perspective, a tiny focal subject. Good for: Scale, journey, landscape, big-picture openers. Not for: Detail work.
---

# Terrain flyover

A big gradient sky with a sun disc, layered fog ridges in atmospheric perspective, a tiny focal subject.

- **Use it when:** Scale, journey, landscape, big-picture openers.
- **Skip it when:** Detail work.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#c77a78` | dawn |
| `#ffd3a0` | sun haze |
| `#4f8fc0` | noon |
| `#b9dbe6` | far ridges at noon |
| `#ff9a6a` | dusk |
| `#27365e` | night ridge |
| `#e0533b` | rocket |

- **Type:** Segoe UI 42 px with wide tracking; tiny labels with a hairline.
- **Light:** One sun that crosses the sky. Far ridges take the sky colour, near ones stay dark.
- **Material:** Nine ridge layers with noise edges and a soft fog band at each foot, fine film grain.
- **Camera:** Glides right; far ridges move at 0.2, near ones at 1. The rocket stays on a thirds line.
- **Transition:** Slow cross-fade, 0.7 s, so it feels like one move.
- **Sound:** Lo-fi bed at 72 bpm, wind, a late soft boom.

## The look (keep these in every scene, not only the first)
- Each ridge is lighter and warmer in the distance.
- One focal point on a thirds line.
- Wide letter-spaced caption.

## How it moves
Parallax: far ridges move 0.2x, near ridges 1x. The sun does not move.

## How the example tells a story in this look
Idea: The longest possible view. A day passes in 24 seconds, and the horizon turns out to be round.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Dawn, rocket on a summit, sun low at the right | Label a rocket draws its line | Glide right |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Morning, one high peak | Amber fog (fuel) and blue fog (oxygen) flood it up to a hairline at 90%; only the tip stays free | Glide, horizon rises |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Noon | White vapour spills down the slope, gas down, rocket up | Glide, no shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Dusk | The trail bends over the ridges, up at the bottom, sideways at the top | Glide faster |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Moonlit clouds | A spark, empty sinks and lighter moves on | Glide |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night, the ridges have closed to a ring of mountains round a blue Earth | The capsule passes above the mountains, the sun rises behind the limb | Pulls back until the planet is whole |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: Blender, Three.js, or layered 2D ridges.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Banding in the sky: add grain.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-sticker-explainer
description: Sticker explainer look for vertical (9:16) video. Cut-out objects with a thick white border scattered on one big canvas with notes and arrows. Good for: Listicles and tool roundups. Pairs well with a host in the corner. Not for: Single-subject deep dives.
---

# Sticker explainer

Cut-out objects with a thick white border scattered on one big canvas with notes and arrows.

- **Use it when:** Listicles and tool roundups. Pairs well with a host in the corner.
- **Skip it when:** Single-subject deep dives.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#2c2a3a` | ink |
| `#ff5a4f` | red |
| `#ffcb3d` | yellow |
| `#4aa8ff` | blue |
| `#5cc27a` | green |
| `#9d7bf2` | purple question and orbit |

- **Type:** Segoe Print notes in red, green or ink. Captions Arial Black with a thick white outline.
- **Light:** Soft light from above, each sticker lifts 4 px off the paper.
- **Material:** Glossy vinyl with a 24 px white border and a light band on the upper left. Pad is dotted paper with a 30 px pitch.
- **Camera:** Slides 720 px along the pad between groups in 0.5 s, then holds. A 2 % push runs under every beat.
- **Transition:** No cut: the camera slides to the next group.
- **Sound:** Lo-fi bed at 100 bpm, peel-and-stick pop per sticker, pencil ticks for notes.

## The look (keep these in every scene, not only the first)
- White outline about 26 px, soft shadow.
- Dotted paper background.
- Handwritten notes and one arrow per sticker.

## How it moves
Stickers "slap" on with a scale 1.2 → 1 and 3-degree rotation. The camera pans across the canvas between groups.

## How the example tells a story in this look
Idea: A student's revision pad. Objects are die-cut stickers, thinking is handwriting.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket on a striped pad sticker, cloud, sun, purple question mark | Stickers slap on at 1.2 scale, up there? is written with an arrow | Slides in, holds |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Open rocket, oxygen bottle and fuel can on the right | Arrows run from bottle and can into the right tanks while they fill, 90% in red | Slide right, hold |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket with a row of cloud stickers | gas down and its arrow appear on the left, rocket up on the right | Slide right, hold |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Rocket on its side with a dotted purple path | not up... then sideways! with a red arrow sticker | Slide right, hold |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | A pair of scissors, stars | The scissors close on the joint, the lower sticker peels away, bye, tank! | Slide right, hold |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth sticker with a dotted ring | The capsule runs round the ring, still falling! is written | Slide right, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas with a stroke-and-fill white outline.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Keep every sticker readable at phone size.
- Do not overlap stickers that carry text.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

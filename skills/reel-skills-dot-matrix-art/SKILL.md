---
name: reel-skills-dot-matrix-art
description: Dot-matrix art look for vertical (9:16) video. A painting drawn into a grid of round LED dots on black, brightness mapped to dot size. Good for: Art-forward explainers, LED-board nostalgia. Not for: Small text.
---

# Dot-matrix art

A painting drawn into a grid of round LED dots on black, brightness mapped to dot size.

- **Use it when:** Art-forward explainers, LED-board nostalgia.
- **Skip it when:** Small text.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#0c1f5c` | night blue |
| `#2f6fd0` | stroke blue |
| `#f2c14e` | star yellow |
| `#8a2f6f` | plum |
| `#c8402f` | fire red |
| `#3fa8d8` | day |
| `#ff9ad0` | pink |
| `#fff6dc` | hull |

- **Type:** Bitmap letters on the dot grid, at least 6 dots tall, on a dark plate.
- **Light:** Dot size is brightness: 1 px for shadow, 3.3 px for full light.
- **Material:** 120 x 213 round lamps at a 6 px pitch on black. The sky is noise stretched along the flow and twisted by two or three whirls.
- **Camera:** Locked wall.
- **Transition:** Blocks of lamps switch over, 0.4 s.
- **Sound:** Lo-fi bed at 92 bpm, chimes, swishes for the wind.

## The look (keep these in every scene, not only the first)
- Black background.
- Dot size encodes brightness, colour encodes hue.
- 120 × 213 dots for 9:16.

## How it moves
The picture is a function of time. Redraw the whole grid each frame at 30 fps.

## How the example tells a story in this look
Idea: A painter was given a stadium screen. The sky feels everything the rocket does.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Blue night with a glowing moon and whirls, green field in short strokes | The sky flows round the rocket | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Plum sky, large open rocket | Tanks fill, 90%, OXYGEN and FUEL in their colours | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red sky | At ignition two whirls form left and right of the flame and pull the strokes down | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Cyan sky | The whirl travels with the rocket and strokes of white and gold stay behind it | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet sky | A burst of strokes at the joint, EMPTY sinks, LIGHTER rises | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark blue, one whirl that fills the frame | The Earth sits in its eye, the capsule draws a ring of strokes | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); bitmap type (kit/pixel-font.js); FFmpeg. Other ways that work: Canvas or Python image library; one draw function per frame.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Pick a dot pitch that survives phone compression (6 px or more).
- The method is inferred.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. Verify on a short test clip first.

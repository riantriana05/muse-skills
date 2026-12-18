---
name: reel-skills-flat-vector
description: Flat vector look for vertical (9:16) video. Solid colour blocks, no outlines, geometric shapes only. Good for: The safe default for explainers, tech and product. Not for: Emotional, tactile subjects.
---

# Flat vector

Solid colour blocks, no outlines, geometric shapes only.

- **Use it when:** The safe default for explainers, tech and product.
- **Skip it when:** Emotional, tactile subjects.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#1c2352` | navy |
| `#3b5bdb` | blue |
| `#8fb6ff` | sky |
| `#ffc9a3` | peach |
| `#ff5147` | red |
| `#fff6ec` | white |

- **Type:** Segoe UI Black, 50 px captions on navy pills, 128 px numbers.
- **Light:** None. Depth comes from overlap and from the order of values: light behind, dark in front.
- **Material:** Solid fills, no outlines, no gradients, no texture. The hull has one darker side band so it stays round.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Iris from the focus point of the next scene, 0.5 s.
- **Sound:** Pulse bed at 110 bpm, one pop per shape that lands.

## The look (keep these in every scene, not only the first)
- 5 to 7 colours total.
- No gradients except the sky.
- Every shape reads as a silhouette.

## How it moves
Shapes scale and slide with eased springs; stagger by 3 to 5 frames. No outlines to animate, so keep silhouettes strong.

## How the example tells a story in this look
Idea: A poster series. Remove the words and each frame still says its sentence through one big shape.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Peach sun disc behind the rocket, two blue triangles, navy ground | Sun scales up, triangles rise, rocket springs in from below | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Blue disc off to the left, open rocket, grid of ten tiles | Nine tiles flip to sky and peach as the tanks fill, one stays navy | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | White field with a peach sun, sky triangles sinking | A red and white wedge of flame reaches the bottom edge of the frame, round clouds part | World sinks, rocket stays centred |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue field, horizon as three concentric bands | A dotted white arc, then one navy arrow pointing right | Bands drift left |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Field split by a diagonal into red and navy | The split opens along the joint, the peach half falls, the other climbs into the red | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Navy, white continents on sky blue, thick blue ring | A peach arc grows along the ring behind the capsule and the number lands on 7.8 | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; SVG.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Without outlines, overlapping same-colour shapes disappear. Check contrast.
- Avoid detail.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

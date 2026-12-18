---
name: reel-skills-glossy-space
description: Glossy space look for vertical (9:16) video. Chrome and pearl planets, a glass ring and a glossy toy-like subject on a deep gradient. Good for: Space, futures, premium tech. Not for: Realistic astronomy.
---

# Glossy space

Chrome and pearl planets, a glass ring and a glossy toy-like subject on a deep gradient.

- **Use it when:** Space, futures, premium tech.
- **Skip it when:** Realistic astronomy.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#5a2fd0` | sky |
| `#ff6fae` | pink planet, nose |
| `#7a5cff` | violet |
| `#38d6f5` | oxygen gumballs |
| `#ffc93c` | fuel gumballs |
| `#fff3f8` | pearl hull |
| `#7be87b` | land |

- **Type:** Segoe UI Black with a soft coloured outline, 50 px captions.
- **Light:** Pink and cyan environment map with two round softboxes, so every ball shows two window highlights.
- **Material:** Physical material with clearcoat 1, roughness 0.12, pearl sheen on the hull; ring and bubbles are thin glass.
- **Camera:** 36 degree lens, everything drifts by 0.2 units, slow pushes.
- **Transition:** Iris, 0.5 s.
- **Sound:** Pulse bed at 104 bpm, sparkles and bubble pops.

## The look (keep these in every scene, not only the first)
- Clearcoat on everything.
- A coloured environment map for the reflections.
- Tiny star points.

## How it moves
Everything floats; the camera drifts. Highlights slide across the glass.

## How the example tells a story in this look
Idea: A toy shop window in zero gravity. Everything looks like it would taste of something.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pink planet curve, lollipop trees, ringed planet behind | Balls bob, the rocket gleams | Slow push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The hull window is open | Gumballs pour in, blue and white above, gold and pink below, up to 90% | Push to 18 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pad seen from the planet surface | Bubbles swell out of the engine and drift off | Rises with the rocket |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Violet space, pink planet sinks | A string of pearls marks the path | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Planets at the edges | The stage tumbles like a toy, highlights run over it | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Glossy Earth, wide glass ring | The upper stage slides along the ring | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (MeshPhysicalMaterial + env map); Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Transmission is expensive, so keep the ring thin.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-claymation
description: Claymation look for vertical (9:16) video. Lumpy matte plasticine, fingerprint bumps, warm soft light, slightly crooked shapes. Good for: Warm, funny, handmade stories. Not for: Precision and tech detail.
---

# Claymation

Lumpy matte plasticine, fingerprint bumps, warm soft light, slightly crooked shapes.

- **Use it when:** Warm, funny, handmade stories.
- **Skip it when:** Precision and tech detail.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f3e7d3` | cream clay |
| `#d9452f` | red clay |
| `#f5c33b` | yellow |
| `#4fa6dc` | blue |
| `#f08a35` | orange |
| `#86b75a` | hills |
| `#4b4a55` | charcoal bands |

- **Type:** Cooper Black. Words are pressed into clay tiles; captions cream with a brown outline, 54 px.
- **Light:** One warm lamp from the upper left with a soft edge, a cool bounce from the right, real shadows on the painted backdrop.
- **Material:** Roughness 1, no shine. Bump map with finger ridges and dents; every object is 2 to 4 degrees off axis and its surface is re-seeded every fourth picture.
- **Camera:** Locked on a table tripod with tiny jumps between pictures, as if the table had been bumped.
- **Transition:** Hard cut. Every scene is a new tabletop, as in a real clay film.
- **Sound:** Lo-fi bed at 96 bpm, soft thuds and a boing when the pilot reacts.

## The look (keep these in every scene, not only the first)
- Roughness 1, metalness 0.
- A noisy bump map, never a clean normal.
- Soft warm key and a cool fill.
- Shapes slightly off-axis.

## How it moves
Animate at 8 to 12 fps (stop-motion), with a 1 to 2 px jitter on every object per step.

## How the example tells a story in this look
Idea: A puppet film made on a kitchen table. You should want to press a finger into it.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pad of clay, stack-of-blocks tower, cotton clouds on strings | The pilot looks out of the window, the tile orbit? is placed | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, the front of the hull lifted off | Blue and orange lumps grow in the tanks, three tiles are pressed on | Push in two steps |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pad with clouds of clay | New lumps of smoke are added in each picture, the pilot's mouth becomes an O | Rocket lifted by its rig wire |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Backdrop with painted shadow, a row of clay balls | The rocket leans on a wire, sideways! hangs from two strings | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet backdrop, moon lump | A strand of clay between the stages stretches and snaps, tile bye! | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Clay Earth with green patches pressed on | It turns one notch per picture, the rocket goes round it on a wire | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (MeshStandardMaterial + bump map); Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Smooth 30 fps motion kills the stop-motion feel.
- Keep every shape rounded.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

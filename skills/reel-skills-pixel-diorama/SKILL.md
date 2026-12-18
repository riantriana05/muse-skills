---
name: reel-skills-pixel-diorama
description: Pixel diorama look for vertical (9:16) video. A floating isometric island built from blocks, drawn at 160 × 284 and snapped to the palette. Good for: Places, systems, "tiny world" stories. Not for: Fast action.
---

# Pixel diorama

A floating isometric island built from blocks, drawn at 160 × 284 and snapped to the palette.

- **Use it when:** Places, systems, "tiny world" stories.
- **Skip it when:** Fast action.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#a5d65a` | meadow |
| `#4a9be8` | sea and oxygen |
| `#ef8354` | fuel and fins |
| `#ffcf6b` | sand light |
| `#b9c4d9` | hull side |
| `#fff4dc` | hull top |
| `#3b3a6e` | night slab |
| `#1b1a33` | outline |

- **Type:** Bitmap font, captions in framed boxes, tags with a dark outline.
- **Light:** Fixed: top 100%, left 80%, right 62%. A dithered sky gradient behind.
- **Material:** 180 x 320 native pixels at exactly 4x. No half pixels, no rotation of blocks.
- **Camera:** Fixed isometric view, the island bobs by one pixel.
- **Transition:** Blocks fall in and out, 0.36 s.
- **Sound:** Chip bed at 108 bpm, one blip per wave of blocks.

## The look (keep these in every scene, not only the first)
- Three face tones per block.
- Limited palette, integer scale.
- Clouds are rectangles.

## How it moves
Blocks pop up in a wave from the centre. Tiny parts loop at 6 fps. The island bobs one pixel up and down.

## How the example tells a story in this look
Idea: A pocket world. Fuel, smoke, sea and planet are all stacked from one kind of cube.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Meadow island with block trees, rocket in the middle | The island pops up from the centre outward, ORBIT? on top | Fixed |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Checker floor, ten big cubes in front of the rocket | Nine cubes turn blue or orange, 90% counts beside them | Fixed |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Meadow breaking up into grey smoke cubes | Cubes jump outward in a ring, DOWN left, UP right | Fixed, 1 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Half land, half sea below | Rocket of blocks lies on its side, white cubes mark the path | World scrolls diagonally |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet dusk | The lower part sinks block by block, the upper one flies on, DROP and LIGHTER | Fixed |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Voxel Earth with a ring of white cubes | The Earth turns in steps, the capsule rides the ring | Fixed |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); bitmap type (kit/pixel-font.js); FFmpeg. Other ways that work: HyperFrames; iso projection + palette quantiser.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Plan the grid first, or the isometric edges alias badly.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

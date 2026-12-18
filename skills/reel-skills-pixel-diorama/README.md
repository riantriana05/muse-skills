# Pixel diorama

A floating isometric island built from blocks, drawn at 160 × 284 and snapped to the palette.

[![Storyboard of the rocket story in the Pixel diorama look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/pixel-diorama.mp4)

**[Watch the 24 second example](../../../showcase/rocket/pixel-diorama.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · bitmap type (kit/pixel-font.js) · FFmpeg |
| You could also build it with | HyperFrames · iso projection + palette quantiser |
| Cost | free, local |

**Use it when:** Places, systems, "tiny world" stories.
**Skip it when:** Fast action.

## The idea

A pocket world. Fuel, smoke, sea and planet are all stacked from one kind of cube.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Meadow island with block trees, rocket in the middle | The island pops up from the centre outward, ORBIT? on top | Fixed |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Checker floor, ten big cubes in front of the rocket | Nine cubes turn blue or orange, 90% counts beside them | Fixed |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Meadow breaking up into grey smoke cubes | Cubes jump outward in a ring, DOWN left, UP right | Fixed, 1 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Half land, half sea below | Rocket of blocks lies on its side, white cubes mark the path | World scrolls diagonally |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet dusk | The lower part sinks block by block, the upper one flies on, DROP and LIGHTER | Fixed |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Voxel Earth with a ring of white cubes | The Earth turns in steps, the capsule rides the ring | Fixed |

## The look, as rules

- Three face tones per block.
- Limited palette, integer scale.
- Clouds are rectangles.

## How it moves

Blocks pop up in a wave from the centre. Tiny parts loop at 6 fps. The island bobs one pixel up and down.

## Pitfalls

- Plan the grid first, or the isometric edges alias badly.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/pixel-diorama&play`
- **Render it again:** `node scripts/render-story.mjs pixel-diorama --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Pixel diorama* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Pixel diorama" look from reel-skills.
Read styles/game-and-retro/pixel-diorama/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A pocket world. Fuel, smoke, sea and planet are all stacked from one kind of cube. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #a5d65a meadow, #4a9be8 sea and oxygen, #ef8354 fuel and fins, #ffcf6b sand light, #b9c4d9 hull side, #fff4dc hull top, #3b3a6e night slab, #1b1a33 outline.
Type: Bitmap font, captions in framed boxes, tags with a dark outline.
Light: Fixed: top 100%, left 80%, right 62%. A dithered sky gradient behind.
Material: 180 x 320 native pixels at exactly 4x. No half pixels, no rotation of blocks.
Camera: Fixed isometric view, the island bobs by one pixel.
Transition: Blocks fall in and out, 0.36 s.
Sound: Chip bed at 108 bpm, one blip per wave of blocks.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: Pixel Diorama

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

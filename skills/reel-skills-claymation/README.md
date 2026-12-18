# Claymation

Lumpy matte plasticine, fingerprint bumps, warm soft light, slightly crooked shapes.

[![Storyboard of the rocket story in the Claymation look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/claymation.mp4)

**[Watch the 24 second example](../../../showcase/rocket/claymation.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (MeshStandardMaterial + bump map) · Blender |
| Cost | free, local, GPU optional |

**Use it when:** Warm, funny, handmade stories.
**Skip it when:** Precision and tech detail.

## The idea

A puppet film made on a kitchen table. You should want to press a finger into it.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pad of clay, stack-of-blocks tower, cotton clouds on strings | The pilot looks out of the window, the tile orbit? is placed | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, the front of the hull lifted off | Blue and orange lumps grow in the tanks, three tiles are pressed on | Push in two steps |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pad with clouds of clay | New lumps of smoke are added in each picture, the pilot's mouth becomes an O | Rocket lifted by its rig wire |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Backdrop with painted shadow, a row of clay balls | The rocket leans on a wire, sideways! hangs from two strings | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet backdrop, moon lump | A strand of clay between the stages stretches and snaps, tile bye! | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Clay Earth with green patches pressed on | It turns one notch per picture, the rocket goes round it on a wire | Locked |

## The look, as rules

- Roughness 1, metalness 0.
- A noisy bump map, never a clean normal.
- Soft warm key and a cool fill.
- Shapes slightly off-axis.

## How it moves

Animate at 8 to 12 fps (stop-motion), with a 1 to 2 px jitter on every object per step.

## Pitfalls

- Smooth 30 fps motion kills the stop-motion feel.
- Keep every shape rounded.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/claymation&play`
- **Render it again:** `node scripts/render-story.mjs claymation --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Claymation* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Claymation" look from reel-skills.
Read styles/game-and-retro/claymation/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A puppet film made on a kitchen table. You should want to press a finger into it. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f3e7d3 cream clay, #d9452f red clay, #f5c33b yellow, #4fa6dc blue, #f08a35 orange, #86b75a hills, #4b4a55 charcoal bands.
Type: Cooper Black. Words are pressed into clay tiles; captions cream with a brown outline, 54 px.
Light: One warm lamp from the upper left with a soft edge, a cool bounce from the right, real shadows on the painted backdrop.
Material: Roughness 1, no shine. Bump map with finger ridges and dents; every object is 2 to 4 degrees off axis and its surface is re-seeded every fourth picture.
Camera: Locked on a table tripod with tiny jumps between pictures, as if the table had been bumped.
Transition: Hard cut. Every scene is a new tabletop, as in a real clay film.
Sound: Lo-fi bed at 96 bpm, soft thuds and a boing when the pilot reacts.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: Claymation
- its-applied-ai.com/r/styles #45 "Claymation" (rocket launch)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

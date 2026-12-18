# Shape morph

One shape turns into the next; the trail shows the in-between states.

[![Storyboard of the rocket story in the Shape morph look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/shape-morph.mp4)

**[Watch the 24 second example](../../../showcase/rocket/shape-morph.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · GSAP MorphSVG or manual path interpolation |
| Cost | free, local |

**Use it when:** Transformations: idea → product, stage 1 → stage 2.
**Skip it when:** Literal, detailed subjects.

## The idea

One shape, many answers. Each sentence is the next thing the same outline can become.

## Art direction

| Colour | Use |
|---|---|
| `#2a1458` | to #6a2a8c question |
| `#12305e` | to #1f6f8f tanks |
| `#5a1638` | to #b2472f fire |
| `#1a2468` | to #7a3fa8 turn |
| `#3a1250` | to #c03a6a staging |
| `#ffffff` | the shape |

- **Type:** Segoe UI bold, 47 px captions, 96 px number inside the shape.
- **Light:** The shape glows: a 30 px halo in the accent colour and a vertical white-to-tint gradient.
- **Material:** Soft light on a deep radial gradient. Trails are 8 to 12 thin outlines of earlier states.
- **Camera:** Fixed view with a slow 2 % push per beat. Step dots at the bottom show the chapter.
- **Transition:** None for the shape. Only the background colour cross-fades in 0.24 s.
- **Sound:** Lo-fi bed at 96 bpm, a sparkle at the end of each morph.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | A dot in a violet field | The dot stretches into a rocket from the bottom up, window and bands fade in | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Teal field | The rocket swells into a rounded tank, two liquids rise in it, 90% in the middle | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red-brown field | The tank narrows back to the rocket, flame and round glows appear, two thin arrows | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Violet-blue field | The rocket rises, bends and flattens into a wide arrow; its earlier outlines stay as a ribbon | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Magenta field | The arrow returns to a rocket that splits in two outlines, the lower one fades with a trail | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Blue field | The lower piece curls into a circle and becomes the Earth, the upper one orbits with a trail | Slow 2 % push |

## The look, as rules

- Soft gradient background, one glowing shape in focus.
- Resample every shape to the same number of points (160 here) and start them at the same corner, or the morph twists.
- One transformation per sentence. A longer chain is fine as long as each stop holds for at least one second.
- Step dots at the bottom show progress.

## How it moves

Morph over 18 to 24 frames with an ease-in-out. Colour shifts in the same time.

## Pitfalls

- Paths need the same point count to morph cleanly.
- Do not morph text.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/shape-morph&play`
- **Render it again:** `node scripts/render-story.mjs shape-morph --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Shape morph* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Shape morph" look from reel-skills.
Read styles/flat-and-sticker/shape-morph/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: One shape, many answers. Each sentence is the next thing the same outline can become. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #2a1458 to #6a2a8c question, #12305e to #1f6f8f tanks, #5a1638 to #b2472f fire, #1a2468 to #7a3fa8 turn, #3a1250 to #c03a6a staging, #ffffff the shape.
Type: Segoe UI bold, 47 px captions, 96 px number inside the shape.
Light: The shape glows: a 30 px halo in the accent colour and a vertical white-to-tint gradient.
Material: Soft light on a deep radial gradient. Trails are 8 to 12 thin outlines of earlier states.
Camera: Fixed view with a slow 2 % push per beat. Step dots at the bottom show the chapter.
Transition: None for the shape. Only the background colour cross-fades in 0.24 s.
Sound: Lo-fi bed at 96 bpm, a sparkle at the end of each morph.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 shape morph

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

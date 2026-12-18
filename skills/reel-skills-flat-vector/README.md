# Flat vector

Solid colour blocks, no outlines, geometric shapes only.

[![Storyboard of the rocket story in the Flat vector look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/flat-vector.mp4)

**[Watch the 24 second example](../../../showcase/rocket/flat-vector.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · SVG |
| Cost | free, local |

**Use it when:** The safe default for explainers, tech and product.
**Skip it when:** Emotional, tactile subjects.

## The idea

A poster series. Remove the words and each frame still says its sentence through one big shape.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Peach sun disc behind the rocket, two blue triangles, navy ground | Sun scales up, triangles rise, rocket springs in from below | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Blue disc off to the left, open rocket, grid of ten tiles | Nine tiles flip to sky and peach as the tanks fill, one stays navy | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | White field with a peach sun, sky triangles sinking | A red and white wedge of flame reaches the bottom edge of the frame, round clouds part | World sinks, rocket stays centred |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue field, horizon as three concentric bands | A dotted white arc, then one navy arrow pointing right | Bands drift left |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Field split by a diagonal into red and navy | The split opens along the joint, the peach half falls, the other climbs into the red | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Navy, white continents on sky blue, thick blue ring | A peach arc grows along the ring behind the capsule and the number lands on 7.8 | Slow 2 % push |

## The look, as rules

- 5 to 7 colours total.
- No gradients except the sky.
- Every shape reads as a silhouette.

## How it moves

Shapes scale and slide with eased springs; stagger by 3 to 5 frames. No outlines to animate, so keep silhouettes strong.

## Pitfalls

- Without outlines, overlapping same-colour shapes disappear. Check contrast.
- Avoid detail.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/flat-vector&play`
- **Render it again:** `node scripts/render-story.mjs flat-vector --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Flat vector* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Flat vector" look from reel-skills.
Read styles/flat-and-sticker/flat-vector/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A poster series. Remove the words and each frame still says its sentence through one big shape. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #1c2352 navy, #3b5bdb blue, #8fb6ff sky, #ffc9a3 peach, #ff5147 red, #fff6ec white.
Type: Segoe UI Black, 50 px captions on navy pills, 128 px numbers.
Light: None. Depth comes from overlap and from the order of values: light behind, dark in front.
Material: Solid fills, no outlines, no gradients, no texture. The hull has one darker side band so it stays round.
Camera: Fixed view with a slow 2 % push per beat.
Transition: Iris from the focus point of the next scene, 0.5 s.
Sound: Pulse bed at 110 bpm, one pop per shape that lands.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 flat vector
- its-applied-ai.com/r/styles #37 "Flat Vector" (paper plane world)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

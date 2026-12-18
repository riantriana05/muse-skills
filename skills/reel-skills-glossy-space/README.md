# Glossy space

Chrome and pearl planets, a glass ring and a glossy toy-like subject on a deep gradient.

[![Storyboard of the rocket story in the Glossy space look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/glossy-space.mp4)

**[Watch the 24 second example](../../../showcase/rocket/glossy-space.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (MeshPhysicalMaterial + env map) · Blender |
| Cost | free, local, GPU helps |

**Use it when:** Space, futures, premium tech.
**Skip it when:** Realistic astronomy.

## The idea

A toy shop window in zero gravity. Everything looks like it would taste of something.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pink planet curve, lollipop trees, ringed planet behind | Balls bob, the rocket gleams | Slow push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The hull window is open | Gumballs pour in, blue and white above, gold and pink below, up to 90% | Push to 18 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pad seen from the planet surface | Bubbles swell out of the engine and drift off | Rises with the rocket |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Violet space, pink planet sinks | A string of pearls marks the path | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Planets at the edges | The stage tumbles like a toy, highlights run over it | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Glossy Earth, wide glass ring | The upper stage slides along the ring | Locked |

## The look, as rules

- Clearcoat on everything.
- A coloured environment map for the reflections.
- Tiny star points.

## How it moves

Everything floats; the camera drifts. Highlights slide across the glass.

## Pitfalls

- Transmission is expensive, so keep the ring thin.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/glossy-space&play`
- **Render it again:** `node scripts/render-story.mjs glossy-space --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Glossy space* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Glossy space" look from reel-skills.
Read styles/3d-and-cinematic/glossy-space/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A toy shop window in zero gravity. Everything looks like it would taste of something. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #5a2fd0 sky, #ff6fae pink planet, nose, #7a5cff violet, #38d6f5 oxygen gumballs, #ffc93c fuel gumballs, #fff3f8 pearl hull, #7be87b land.
Type: Segoe UI Black with a soft coloured outline, 50 px captions.
Light: Pink and cyan environment map with two round softboxes, so every ball shows two window highlights.
Material: Physical material with clearcoat 1, roughness 0.12, pearl sheen on the hull; ring and bubbles are thin glass.
Camera: 36 degree lens, everything drifts by 0.2 units, slow pushes.
Transition: Iris, 0.5 s.
Sound: Pulse bed at 104 bpm, sparkles and bubble pops.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: glossy space

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

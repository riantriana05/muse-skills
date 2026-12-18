# Data in 3D

Extruded bars or stacks in perspective with a slow camera drift.

[![Storyboard of the rocket story in the Data in 3D look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/data-3d.mp4)

**[Watch the 24 second example](../../../showcase/rocket/data-3d.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (in HyperFrames) · Blender |
| Cost | free, local, CPU or GPU |

**Use it when:** Comparing a handful of magnitudes when you want a premium, tactile feel.
**Skip it when:** Precise reading of small differences. Perspective distorts comparison.

## The idea

A museum model of the numbers. Bars are objects with weight and shadow, and the rocket interacts with them.

## Art direction

| Colour | Use |
|---|---|
| `#e9e4f5` | floor |
| `#ff7a59` | height |
| `#5b6cff` | speed |
| `#22c3a6` | weight after staging |
| `#2b2250` | ink and weight before staging |
| `#5fc6ff` | oxygen |
| `#ffa23f` | fuel |

- **Type:** Bahnschrift bold, value labels stand on top of their bar and face the camera.
- **Light:** One warm sun from the upper left with a soft shadow, strong lavender sky fill.
- **Material:** Matte painted wood, roughness 0.75, no textures.
- **Camera:** 34 degree lens, 30 units away, drifts about 6 degrees per beat.
- **Transition:** Pages rise, 0.4 s.
- **Sound:** Pulse at 100 bpm, pops as bars land, coin at 90%.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty chart floor, rocket on the first slot, a translucent blue plate marks 200 km | Plate fades in with its label | Drifts left to right |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket left with open tanks, tower of slabs right | Nine blue and orange slabs drop and stack with the tank level, one pale slab lands last as the remaining 10% | Drifts |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket centre on a single slot | The bar grows out of the floor and lifts the rocket, height counts in km | Drifts, small shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two rows of bars, orange height in front, blue speed behind | Bars grow in a wave while the rocket leans over their tops | Drifts |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Weight bars step down left to right | A dark block breaks off at the fourth bar and tumbles to the floor while the stages part above | Drifts the other way |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | White and blue globe with 48 bars around its waist | Bars grow outward with speed, the upper stage circles outside them | Locked, hold |

## The look, as rules

- Low camera angle, small field of view.
- Value labels sit on top of each bar, facing the camera.
- One light, one soft shadow plane.
- Flat bar colours, no textures.

## How it moves

Bars grow from zero with a staggered ease-out. The camera drifts about 6 degrees across the shot, never more.

## Pitfalls

- Keep labels as 2D overlays so they stay crisp.
- Do not rotate the camera past 10 degrees or the bars stop being comparable.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/data-3d&play`
- **Render it again:** `node scripts/render-story.mjs data-3d --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Data in 3D* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Data in 3D" look from reel-skills.
Read styles/data-and-charts/data-3d/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A museum model of the numbers. Bars are objects with weight and shadow, and the rocket interacts with them. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #e9e4f5 floor, #ff7a59 height, #5b6cff speed, #22c3a6 weight after staging, #2b2250 ink and weight before staging, #5fc6ff oxygen, #ffa23f fuel.
Type: Bahnschrift bold, value labels stand on top of their bar and face the camera.
Light: One warm sun from the upper left with a soft shadow, strong lavender sky fill.
Material: Matte painted wood, roughness 0.75, no textures.
Camera: 34 degree lens, 30 units away, drifts about 6 degrees per beat.
Transition: Pages rise, 0.4 s.
Sound: Pulse at 100 bpm, pops as bars land, coin at 90%.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai style list (data 3D entries)
- Three.js
- its-applied-ai.com/r/styles #3 "3D Data Chart" (Three.js, https://github.com/mrdoob/three.js)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

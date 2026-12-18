# Terrain flyover

A big gradient sky with a sun disc, layered fog ridges in atmospheric perspective, a tiny focal subject.

[![Storyboard of the rocket story in the Terrain flyover look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/terrain-flyover.mp4)

**[Watch the 24 second example](../../../showcase/rocket/terrain-flyover.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | Blender, Three.js, or layered 2D ridges |
| Cost | free, local |

**Use it when:** Scale, journey, landscape, big-picture openers.
**Skip it when:** Detail work.

## The idea

The longest possible view. A day passes in 24 seconds, and the horizon turns out to be round.

## Art direction

| Colour | Use |
|---|---|
| `#c77a78` | dawn |
| `#ffd3a0` | sun haze |
| `#4f8fc0` | noon |
| `#b9dbe6` | far ridges at noon |
| `#ff9a6a` | dusk |
| `#27365e` | night ridge |
| `#e0533b` | rocket |

- **Type:** Segoe UI 42 px with wide tracking; tiny labels with a hairline.
- **Light:** One sun that crosses the sky. Far ridges take the sky colour, near ones stay dark.
- **Material:** Nine ridge layers with noise edges and a soft fog band at each foot, fine film grain.
- **Camera:** Glides right; far ridges move at 0.2, near ones at 1. The rocket stays on a thirds line.
- **Transition:** Slow cross-fade, 0.7 s, so it feels like one move.
- **Sound:** Lo-fi bed at 72 bpm, wind, a late soft boom.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Dawn, rocket on a summit, sun low at the right | Label a rocket draws its line | Glide right |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Morning, one high peak | Amber fog (fuel) and blue fog (oxygen) flood it up to a hairline at 90%; only the tip stays free | Glide, horizon rises |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Noon | White vapour spills down the slope, gas down, rocket up | Glide, no shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Dusk | The trail bends over the ridges, up at the bottom, sideways at the top | Glide faster |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Moonlit clouds | A spark, empty sinks and lighter moves on | Glide |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night, the ridges have closed to a ring of mountains round a blue Earth | The capsule passes above the mountains, the sun rises behind the limb | Pulls back until the planet is whole |

## The look, as rules

- Each ridge is lighter and warmer in the distance.
- One focal point on a thirds line.
- Wide letter-spaced caption.

## How it moves

Parallax: far ridges move 0.2x, near ridges 1x. The sun does not move.

## Pitfalls

- Banding in the sky: add grain.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/terrain-flyover&play`
- **Render it again:** `node scripts/render-story.mjs terrain-flyover --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Terrain flyover* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Terrain flyover" look from reel-skills.
Read styles/3d-and-cinematic/terrain-flyover/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The longest possible view. A day passes in 24 seconds, and the horizon turns out to be round. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #c77a78 dawn, #ffd3a0 sun haze, #4f8fc0 noon, #b9dbe6 far ridges at noon, #ff9a6a dusk, #27365e night ridge, #e0533b rocket.
Type: Segoe UI 42 px with wide tracking; tiny labels with a hairline.
Light: One sun that crosses the sky. Far ridges take the sky colour, near ones stay dark.
Material: Nine ridge layers with noise edges and a soft fog band at each foot, fine film grain.
Camera: Glides right; far ridges move at 0.2, near ones at 1. The rocket stays on a thirds line.
Transition: Slow cross-fade, 0.7 s, so it feels like one move.
Sound: Lo-fi bed at 72 bpm, wind, a late soft boom.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes G02

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

# Low-poly city

Faceted towers in a few flat colours, thick fog, sunset, the subject above the skyline.

[![Storyboard of the rocket story in the Low-poly city look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/low-poly-city.mp4)

**[Watch the 24 second example](../../../showcase/rocket/low-poly-city.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js · Blender |
| Cost | free, local |

**Use it when:** Cities, travel, scale, transitions.
**Skip it when:** Fine detail.

## The idea

The city is the dashboard. Its windows count the fuel, its streets point at the sky.

## Art direction

| Colour | Use |
|---|---|
| `#f39c86` | horizon and fog |
| `#9b5d7f` | mid towers |
| `#5b4477` | ground |
| `#3b2f5c` | dark faces |
| `#fff1dc` | hull |
| `#f2594b` | red |
| `#58c4d6` | oxygen windows |
| `#ffab3d` | fuel windows |

- **Type:** Trebuchet MS bold, 50 px captions, labels painted on the towers.
- **Light:** Low sun behind the skyline, violet sky fill, one warm bounce from the street. Flat normals, one tone per face.
- **Material:** Untextured facets in five building colours. Fog takes exactly the horizon colour.
- **Camera:** Eye level on the avenue, 40 degree lens; later above the cloud deck. A 2 % push runs under every beat.
- **Transition:** Hard cut on the beat; the colour of the sky carries over from scene to scene.
- **Sound:** Synth bed at 92 bpm, a chime per group of floors.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Avenue with a dashed centre line running to the rocket, sun behind a tower | Trees pass left and right | Slow dolly forward |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, two gauge towers right of the open rocket | Floors light up in cyan and orange until nine of ten are lit | Push in and slightly right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same street from lower down | Faceted smoke fills the avenue, every window of the city turns on | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | High above the city, facets of cloud | Beads of vapour show the bend, the sun sinks at the horizon | Follows the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Above a violet cloud deck | The dropped stage turns slowly and falls toward the clouds | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Faceted Earth, city lights on its night side, thin orange ring | The upper stage crosses the bright edge | Slow 2 % push |

## The look, as rules

- Flat shading only.
- Fog colour equals the sky horizon colour.
- 5-colour palette for buildings.
- Warm key light, cool shadows.

## How it moves

Slow forward dolly through the towers; the hero element rises from behind them.

## Pitfalls

- Fog is what sells the depth, do not skip it.
- Randomise with a seed.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/low-poly-city&play`
- **Render it again:** `node scripts/render-story.mjs low-poly-city --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Low-poly city* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Low-poly city" look from reel-skills.
Read styles/game-and-retro/low-poly-city/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The city is the dashboard. Its windows count the fuel, its streets point at the sky. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f39c86 horizon and fog, #9b5d7f mid towers, #5b4477 ground, #3b2f5c dark faces, #fff1dc hull, #f2594b red, #58c4d6 oxygen windows, #ffab3d fuel windows.
Type: Trebuchet MS bold, 50 px captions, labels painted on the towers.
Light: Low sun behind the skyline, violet sky fill, one warm bounce from the street. Flat normals, one tone per face.
Material: Untextured facets in five building colours. Fog takes exactly the horizon colour.
Camera: Eye level on the avenue, 40 degree lens; later above the cloud deck. A 2 % push runs under every beat.
Transition: Hard cut on the beat; the colour of the sky carries over from scene to scene.
Sound: Synth bed at 92 bpm, a chime per group of floors.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: low-poly city

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

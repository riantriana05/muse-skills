# Map route

A glowing route draws across a dark map; pins pop on arrival and an ETA chip updates.

[![Storyboard of the rocket story in the Map route look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/map-route.mp4)

**[Watch the 24 second example](../../../showcase/rocket/map-route.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames map block, MapLibre, or hand-drawn SVG |
| Cost | free, local |

**Use it when:** Journeys, supply chains, flights, launches, anything with a path.
**Skip it when:** Real borders where accuracy matters, unless you use a real map source.

## The idea

Turn-by-turn navigation to orbit. The app never breaks character: refuel, depart, heading east, drop-off, arrived.

## Art direction

| Colour | Use |
|---|---|
| `#0b1220` | sea |
| `#18233a` | land |
| `#2c3d60` | coast |
| `#39ffb6` | route |
| `#ffb547` | exhaust and drop-off |
| `#ffffff` | cards |

- **Type:** Segoe UI, 34 px status bar, white label chips.
- **Light:** Route glows with a 26 px blur, everything else is flat.
- **Material:** Vector map with graticule, white cards with 20 to 28 px radius.
- **Camera:** Map zoom is the camera: 34 px per degree at the pad, 8 over the Atlantic, whole globe at the end. A 2 % push runs under every beat.
- **Transition:** Crossfade on a matching map, 0.3 s.
- **Sound:** Lo-fi at 96 bpm, blip per key word, swish per map move.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Dark coast around the pad | Zoom in from region to pad, a white pin card with the rocket pops open | Zoom 13 to 34 |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same place, dimmed, refuel card on top | Tank picture and two bars fill, number counts to 90% | Very slow zoom |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pad in the lower middle | Rocket climbs above its map point, dotted line shows height, smoke spreads on the map | Zoom 34 to 22 |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Open ocean | Green route grows east, rocket turns from up to along the route | Follows the head |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Mid Atlantic, Africa ahead | Lower stage falls off the route and gets its own orange drop-off pin | Zoom out slightly |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Whole globe | Map curls into a ball, the route becomes an orbit passing behind the planet | Zoom out, then hold |

## The look, as rules

- Dark base, low-contrast land, one neon route colour.
- Max 4 labels, white cards.
- Round route line caps and a soft outer glow.

## How it moves

The route path draws at constant speed. The camera follows the head with 20% lag. Each pin pops when the head passes it.

## Pitfalls

- Respect map licences. Use an open tile source or draw an abstract map.
- The preview map is abstract on purpose.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/map-route&play`
- **Render it again:** `node scripts/render-story.mjs map-route --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Map route* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Map route" look from reel-skills.
Read styles/data-and-charts/map-route/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Turn-by-turn navigation to orbit. The app never breaks character: refuel, depart, heading east, drop-off, arrived. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0b1220 sea, #18233a land, #2c3d60 coast, #39ffb6 route, #ffb547 exhaust and drop-off, #ffffff cards.
Type: Segoe UI, 34 px status bar, white label chips.
Light: Route glows with a 26 px blur, everything else is flat.
Material: Vector map with graticule, white cards with 20 to 28 px radius.
Camera: Map zoom is the camera: 34 px per degree at the pad, 8 over the Atlantic, whole globe at the end. A 2 % push runs under every beat.
Transition: Crossfade on a matching map, 0.3 s.
Sound: Lo-fi at 96 bpm, blip per key word, swish per map move.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn Blender/HyperFrames notes: Map Route Trace

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

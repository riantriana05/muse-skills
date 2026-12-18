# Paper relief map

Contours as stacked sheets of paper with real shadows, a dotted route, a pop-up label.

[![Storyboard of the rocket story in the Paper relief map look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/paper-relief-map.mp4)

**[Watch the 24 second example](../../../showcase/rocket/paper-relief-map.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas layered shadows, or Blender with displaced planes |
| Cost | free, local |

**Use it when:** Places, terrain, spread of something over land.
**Skip it when:** Anything not geographic.

## The idea

A museum relief map. The higher the rocket, the further its shadow slides from it, so the viewer reads height without one number.

## Art direction

| Colour | Use |
|---|---|
| `#a9cdd3` | sea |
| `#dfe3c3` | beach |
| `#a9bf86` | lowland |
| `#c9b184` | hills |
| `#cf4632` | route and pins |
| `#e7a64a` | fuel |
| `#2c3a3f` | deep space |

- **Type:** Georgia bold captions on cream card, 47 px. Map labels on folded tags with a pin point.
- **Light:** Single light from the top left at about 35 degrees. Shadow offset is proportional to height: 12 px for a land band, up to 120 px for the rocket.
- **Material:** Stacked card with fibre, one colour per height band, lighter toward the top; sea has faint printed wave lines.
- **Camera:** Exactly vertical. In beat 2 the map is cut and shown from the side as a section. A 2 % push runs under every beat.
- **Transition:** Cross-fade of 0.4 s while the land slides out underneath.
- **Sound:** Lo-fi bed at 86 bpm, paper pops as bands stack.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Island in five card bands left of centre, rocket lying on the pad ring, tag launch pad | Bands rise one by one, the rocket is placed last | Slow 2 % push from above |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The same card cut open: strips of soil below, rocket standing, pile of ten strips at the right | Nine coloured strips land on one white strip, 90% above them | Side section, slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Island from above, round paper clouds around the pad | Clouds unroll outward, the shadow of the rocket starts to leave it, tags rocket up and gas down | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | The island leaves to the left, open sea | Rocket points right on a dotted red route, its shadow is now a hand width away | Map scrolls left under the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Open sea | The empty stage turns and its shadow closes in on it while the shadow of the upper stage stays far | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark card, Earth as stacked blue rings with raised continents | The capsule follows red pins that form a full ring | Slow 2 % push |

## The look, as rules

- One colour per elevation band, getting lighter towards the top.
- Shadow blur 16 px, offset 12 px.
- Sea has faint wave lines.

## How it moves

Layers rise one by one with a small overshoot. A dotted route draws across the top.

## Pitfalls

- Shadows must fall the same direction on every layer.
- Do not use real borders unless you have a source.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/paper-relief-map&play`
- **Render it again:** `node scripts/render-story.mjs paper-relief-map --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Paper relief map* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Paper relief map" look from reel-skills.
Read styles/paper-and-print/paper-relief-map/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A museum relief map. The higher the rocket, the further its shadow slides from it, so the viewer reads height without one number. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #a9cdd3 sea, #dfe3c3 beach, #a9bf86 lowland, #c9b184 hills, #cf4632 route and pins, #e7a64a fuel, #2c3a3f deep space.
Type: Georgia bold captions on cream card, 47 px. Map labels on folded tags with a pin point.
Light: Single light from the top left at about 35 degrees. Shadow offset is proportional to height: 12 px for a land band, up to 120 px for the rocket.
Material: Stacked card with fibre, one colour per height band, lighter toward the top; sea has faint printed wave lines.
Camera: Exactly vertical. In beat 2 the map is cut and shown from the side as a section. A 2 % push runs under every beat.
Transition: Cross-fade of 0.4 s while the land slides out underneath.
Sound: Lo-fi bed at 86 bpm, paper pops as bands stack.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: Paper Relief Map, Paper Pop-Up

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

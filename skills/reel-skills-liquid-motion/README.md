# Liquid motion

Iridescent blobs and a ribbon with glossy reflections and slow gradients.

[![Storyboard of the rocket story in the Liquid motion look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/liquid-motion.mp4)

**[Watch the 24 second example](../../../showcase/rocket/liquid-motion.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · one fragment shader that ray-marches a distance field (three.js as the WebGL host) · FFmpeg |
| You could also build it with | Blender metaballs with a glossy material · TouchDesigner or any tool that runs a fragment shader |
| Cost | free, local, GPU helps |

**Use it when:** Abstract openers, transitions, brand moments.
**Skip it when:** Anything literal.

## The idea

One liquid that keeps its volume in mind. Filling makes it fat, burning makes it thin, staging is a drop that lets go.

## Art direction

| Colour | Use |
|---|---|
| `#090514` | background low |
| `#1a0b33` | background high |
| `#ff5aa0` | reflected pink |
| `#26bfff` | reflected cyan |
| `#ffa040` | reflected amber |

- **Type:** Segoe UI Variable Light for words, bold 48 px captions with a soft shadow.
- **Light:** An invented studio: pink left, cyan right, amber from below, one bent white strip. The surface shows nothing but this reflection.
- **Material:** Mirror with a thin-film colour shift that depends on the viewing angle, and a bright rim.
- **Camera:** Almost orthographic, fixed; the liquid moves.
- **Transition:** Fade, 0.5 s.
- **Sound:** Lo-fi bed at 84 bpm, wet pops and one boing for the pinch-off.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Puddle and twelve drops | Drops circle inward, merge and grow upward into a rocket, orbit? | Fixed |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Slim rocket | Nine drops fly in from both sides, the body swells with each one, 90% | Fixed |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over a puddle | Drops run down and spread into a wide pool, the body rises out of it | Fixed |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue field | The rocket pulls a twisted ribbon behind it round the bend, sideways | Fixed |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet field | A neck forms, thins and snaps, small drops fly, the lower part sinks | Fixed |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Cyan field, large sphere with slow waves | A drop-shaped rocket circles with a tail of drops | Fixed |

## The look, as rules

- High metalness, low roughness, iridescence.
- A colourful environment is the whole look: without it the shape is grey.
- Dark background.
- Blend all parts with a smooth minimum, so contact makes a neck and separation makes drops.
- Volume is meaning: the body swells as it fills.

## How it moves

Blobs inflate and merge; the ribbon twists. Everything is slow and eased.

## Pitfalls

- A plain environment map makes it grey.
- Keep the blob count low.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/liquid-motion&play`
- **Render it again:** `node scripts/render-story.mjs liquid-motion --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Liquid motion* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Liquid motion" look from reel-skills.
Read styles/ui-type-abstract/liquid-motion/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: One liquid that keeps its volume in mind. Filling makes it fat, burning makes it thin, staging is a drop that lets go. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #090514 background low, #1a0b33 background high, #ff5aa0 reflected pink, #26bfff reflected cyan, #ffa040 reflected amber.
Type: Segoe UI Variable Light for words, bold 48 px captions with a soft shadow.
Light: An invented studio: pink left, cyan right, amber from below, one bent white strip. The surface shows nothing but this reflection.
Material: Mirror with a thin-film colour shift that depends on the viewing angle, and a bright rim.
Camera: Almost orthographic, fixed; the liquid moves.
Transition: Fade, 0.5 s.
Sound: Lo-fi bed at 84 bpm, wet pops and one boing for the pinch-off.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 liquid

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

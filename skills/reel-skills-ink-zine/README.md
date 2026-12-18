# Ink zine (riso)

Three inks printed one after another on cream paper, slightly off register.

[![Storyboard of the rocket story in the Ink zine (riso) look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/ink-zine.mp4)

**[Watch the 24 second example](../../../showcase/rocket/ink-zine.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas halftone, multiply blend |
| Cost | free, local |

**Use it when:** Indie, editorial, culture and opinion pieces.
**Skip it when:** Anything that needs precise colour.

## The idea

A six-page fan zine run off at night on a three-colour copier. The story advances one printed page per beat, and the misprint is part of the charm.

## Art direction

| Colour | Use |
|---|---|
| `#ffd400` | ink one |
| `#ff3f8e` | ink two |
| `#1f5fd8` | ink three |
| `#f5efdf` | uncoated paper |

- **Type:** Impact page titles in blue, 78 px, top left. Courier bold for captions and the page footer.
- **Light:** None. Tone is made by dot size only: yellow at 15 degrees, pink at 45, blue at 75.
- **Material:** Multiply blending, so blue over yellow prints dark green and pink over yellow prints orange. Dots are 6 to 9 px, each ink is shifted 3 to 5 px and jitters 1 px at 8 fps.
- **Camera:** Locked page with a 40 px margin and registration crosses in the corners.
- **Transition:** Hard page change. The new page prints yellow first, pink after 0.15 s, blue after 0.3 s.
- **Sound:** Lo-fi bed at 98 bpm, one mechanical snap per ink pass.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Title HOW?, truss tower left, rocket over a huge yellow sun disc, pink question mark right | The three inks arrive one after another and the rocket becomes complete | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Title FULL TANKS, open rocket left, 90% in pink, ten dotted squares in two rows | Squares print in pairs, the tank halftone grows denser as it fills | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Title KA-BOOM, yellow rays from the nozzle, smoke rings in all three inks | DOWN stamps left in pink, UP stamps right in blue and climbs with the rocket | Locked with a 3 px misprint shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Title LEAN IN, curved horizon of three overlapping dot fields | Rocket arcs over on a dotted pink path, a pink arrow lengthens to the right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Title DROP IT on a full blue dot field | The lower half slides away in blue, the upper half keeps all three inks and its flame | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Title IN ORBIT with the speed beside it, yellow Earth knocked out of the blue field | The rocket travels on a dotted pink ring, the speed counts to 7.8 | Locked |

## The look, as rules

- Exactly three inks (yellow, pink, blue here) with multiply blending.
- Halftone dots at different angles per ink.
- Cream paper with grain.
- Monospace caption.

## How it moves

Each ink layer is offset by a few pixels and jitters 1 to 2 px at 8 fps. Layers "print" in one after another.

## Pitfalls

- Registration error is the style. Keep it, but under 8 px.
- Light text on halftone needs a solid backing.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/ink-zine&play`
- **Render it again:** `node scripts/render-story.mjs ink-zine --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Ink zine (riso)* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Ink zine (riso)" look from reel-skills.
Read styles/paper-and-print/ink-zine/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A six-page fan zine run off at night on a three-colour copier. The story advances one printed page per beat, and the misprint is part of the charm. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #ffd400 ink one, #ff3f8e ink two, #1f5fd8 ink three, #f5efdf uncoated paper.
Type: Impact page titles in blue, 78 px, top left. Courier bold for captions and the page footer.
Light: None. Tone is made by dot size only: yellow at 15 degrees, pink at 45, blue at 75.
Material: Multiply blending, so blue over yellow prints dark green and pink over yellow prints orange. Dots are 6 to 9 px, each ink is shifted 3 to 5 px and jitters 1 px at 8 fps.
Camera: Locked page with a 40 px margin and registration crosses in the corners.
Transition: Hard page change. The new page prints yellow first, pink after 0.15 s, blue after 0.3 s.
Sound: Lo-fi bed at 98 bpm, one mechanical snap per ink pass.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- cth9191/animate (MIT)
- rough (MIT)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

# Cut paper

Every shape is a sheet of paper with a hard drop shadow, torn edges and visible grain.

[![Storyboard of the rocket story in the Cut paper look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/cut-paper.mp4)

**[Watch the 24 second example](../../../showcase/rocket/cut-paper.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas or SVG with a drop-shadow filter |
| Cost | free, local |

**Use it when:** Warm, human explainers. Fast and cheap to build.
**Skip it when:** Crisp technical diagrams.

## The idea

A children's paper theatre. Every idea is a thing scissors can do: stack strips, pull a sheet away, stitch a path, snip a rocket in two.

## Art direction

| Colour | Use |
|---|---|
| `#f3dfbf` | sand sky |
| `#e9a36b` | near dunes |
| `#7c3b3f` | ground sheet |
| `#3e8e8c` | workshop teal |
| `#d8432f` | nose, fins, key words |
| `#f2b33d` | sun and fuel |
| `#6fb7c9` | oxygen |
| `#23304d` | night |

- **Type:** Georgia bold 47 px on a cream strip with a hard shadow. Numbers are cut in the same serif, up to 100 px.
- **Light:** One lamp from the top left. Each layer drops a shadow 5 to 12 px down and right; higher layers have softer, longer shadows.
- **Material:** Matte card with visible fibre grain. Edges are polygons with 2 to 4 px of irregularity, never perfect circles.
- **Camera:** Straight down on the table, no perspective. Depth comes only from shadows.
- **Transition:** The page tears from left to right and the next sheet is already lying under it, 0.6 s.
- **Sound:** Lo-fi bed at 88 bpm, paper snaps as pieces land, whoosh under the tear.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Sand sky, yellow paper sun top right, three dune layers, rocket standing slightly left of centre | Dunes slide up one after another, then the rocket is pushed up from below and settles | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Teal table, rocket enlarged with its front sheet pulled off, a column of ten strips on the right | Nine strips drop on the pile in fuel yellow and oxygen blue, the tenth stays white, 90% is cut above them | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | The dune set again with a red arrow left and a teal arrow right | White cloud sheets push out from under the engine, the red arrow points down first, the teal one answers | Locked, rocket climbs 70 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Four torn mountain layers fading from blue to sand, stars pinned at the top | A white stitched line follows the rocket from the cloud deck while it leans to 76 degrees | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Navy sheet with punched dots, rocket on a diagonal | A red label reads snip!, the lower half falls away turning, a paper flame opens on the upper half | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Two ragged navy discs, blue Earth with green continents glued on, speed on top | The small upper stage slides along a dashed stitch around the Earth | Locked, last second holds |

## The look, as rules

- Layered paper: each layer has its own shadow offset (about 5 px, 8 px).
- Torn or scissor-cut edges, never perfect circles.
- Muted palette, one saturated accent.
- Subtle fibre grain across the whole frame.

## How it moves

Pieces slide in from off-screen on a straight path, overshoot slightly, and settle. Hold every shape for at least 6 frames; no smooth morphing.

## Pitfalls

- If shadows are soft and symmetric it reads as flat design, not paper.
- Do not tween rotations smoothly. Paper is posed.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/cut-paper&play`
- **Render it again:** `node scripts/render-story.mjs cut-paper --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Cut paper* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Cut paper" look from reel-skills.
Read styles/paper-and-print/cut-paper/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A children's paper theatre. Every idea is a thing scissors can do: stack strips, pull a sheet away, stitch a path, snip a rocket in two. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f3dfbf sand sky, #e9a36b near dunes, #7c3b3f ground sheet, #3e8e8c workshop teal, #d8432f nose, fins, key words, #f2b33d sun and fuel, #6fb7c9 oxygen, #23304d night.
Type: Georgia bold 47 px on a cream strip with a hard shadow. Numbers are cut in the same serif, up to 100 px.
Light: One lamp from the top left. Each layer drops a shadow 5 to 12 px down and right; higher layers have softer, longer shadows.
Material: Matte card with visible fibre grain. Edges are polygons with 2 to 4 px of irregularity, never perfect circles.
Camera: Straight down on the table, no perspective. Depth comes only from shadows.
Transition: The page tears from left to right and the next sheet is already lying under it, 0.6 s.
Sound: Lo-fi bed at 88 bpm, paper snaps as pieces land, whoosh under the tear.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- papercut-explainer (MIT)
- vox-director (MIT)
- its-applied-ai.com/r/styles #2 "Paper-Cut" (lemo-opuscar, https://github.com/lemomo-ai/lemo-opuscar)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

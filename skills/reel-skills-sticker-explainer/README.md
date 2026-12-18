# Sticker explainer

Cut-out objects with a thick white border scattered on one big canvas with notes and arrows.

[![Storyboard of the rocket story in the Sticker explainer look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/sticker-explainer.mp4)

**[Watch the 24 second example](../../../showcase/rocket/sticker-explainer.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas with a stroke-and-fill white outline |
| Cost | free, local |

**Use it when:** Listicles and tool roundups. Pairs well with a host in the corner.
**Skip it when:** Single-subject deep dives.

## The idea

A student's revision pad. Objects are die-cut stickers, thinking is handwriting.

## Art direction

| Colour | Use |
|---|---|
| `#2c2a3a` | ink |
| `#ff5a4f` | red |
| `#ffcb3d` | yellow |
| `#4aa8ff` | blue |
| `#5cc27a` | green |
| `#9d7bf2` | purple question and orbit |

- **Type:** Segoe Print notes in red, green or ink. Captions Arial Black with a thick white outline.
- **Light:** Soft light from above, each sticker lifts 4 px off the paper.
- **Material:** Glossy vinyl with a 24 px white border and a light band on the upper left. Pad is dotted paper with a 30 px pitch.
- **Camera:** Slides 720 px along the pad between groups in 0.5 s, then holds. A 2 % push runs under every beat.
- **Transition:** No cut: the camera slides to the next group.
- **Sound:** Lo-fi bed at 100 bpm, peel-and-stick pop per sticker, pencil ticks for notes.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket on a striped pad sticker, cloud, sun, purple question mark | Stickers slap on at 1.2 scale, up there? is written with an arrow | Slides in, holds |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Open rocket, oxygen bottle and fuel can on the right | Arrows run from bottle and can into the right tanks while they fill, 90% in red | Slide right, hold |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket with a row of cloud stickers | gas down and its arrow appear on the left, rocket up on the right | Slide right, hold |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Rocket on its side with a dotted purple path | not up... then sideways! with a red arrow sticker | Slide right, hold |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | A pair of scissors, stars | The scissors close on the joint, the lower sticker peels away, bye, tank! | Slide right, hold |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth sticker with a dotted ring | The capsule runs round the ring, still falling! is written | Slide right, hold |

## The look, as rules

- White outline about 26 px, soft shadow.
- Dotted paper background.
- Handwritten notes and one arrow per sticker.

## How it moves

Stickers "slap" on with a scale 1.2 → 1 and 3-degree rotation. The camera pans across the canvas between groups.

## Pitfalls

- Keep every sticker readable at phone size.
- Do not overlap stickers that carry text.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/sticker-explainer&play`
- **Render it again:** `node scripts/render-story.mjs sticker-explainer --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Sticker explainer* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Sticker explainer" look from reel-skills.
Read styles/flat-and-sticker/sticker-explainer/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A student's revision pad. Objects are die-cut stickers, thinking is handwriting. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #2c2a3a ink, #ff5a4f red, #ffcb3d yellow, #4aa8ff blue, #5cc27a green, #9d7bf2 purple question and orbit.
Type: Segoe Print notes in red, green or ink. Captions Arial Black with a thick white outline.
Light: Soft light from above, each sticker lifts 4 px off the paper.
Material: Glossy vinyl with a 24 px white border and a light band on the upper left. Pad is dotted paper with a 30 px pitch.
Camera: Slides 720 px along the pad between groups in 0.5 s, then holds. A 2 % push runs under every beat.
Transition: No cut: the camera slides to the next group.
Sound: Lo-fi bed at 100 bpm, peel-and-stick pop per sticker, pencil ticks for notes.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 sticker explainer

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

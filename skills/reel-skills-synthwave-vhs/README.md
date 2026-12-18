# Synthwave + VHS

Striped sun, neon grid floor, silhouettes, scanlines, colour fringing and tape noise.

[![Storyboard of the rocket story in the Synthwave + VHS look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/synthwave-vhs.mp4)

**[Watch the 24 second example](../../../showcase/rocket/synthwave-vhs.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas + per-channel offset post-process |
| Cost | free, local |

**Use it when:** Music, hype, 80s topics.
**Skip it when:** Detailed information.

## The idea

The launch as the opening titles of a 1986 TV series recorded off air.

## Art direction

| Colour | Use |
|---|---|
| `#0d0430` | sky top |
| `#7a2bd6` | violet |
| `#ff2fa8` | grid and left rim |
| `#2ff3ff` | right rim and accent |
| `#ffe14d` | sun top |
| `#ff8a3c` | sun bottom |

- **Type:** Heavy italic chrome titles with a horizon line in the letters. Captions in capitals, 44 px, glow in pink.
- **Light:** The sun is behind everything, so the hull is nearly black with a pink rim on the left and a cyan rim on the right.
- **Material:** Neon lines with a 12 px glow, then the tape: 4 px colour split, scanlines, noise strip at the bottom, tracking band every 4 s.
- **Camera:** Grid scrolls toward the viewer at constant speed, the camera stays.
- **Transition:** Tape glitch, 0.3 s.
- **Sound:** Synth bed at 100 bpm with an arpeggio, tape hiss, sparkle on titles.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Striped sun dead centre, rocket in front of it, wire mountains | Grid runs, ORBIT? title flies in | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Dark grid room, rocket open, tanks in cyan and pink | An 18-bar meter climbs to 90% from cyan through orange to pink | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Sun and grid again | Rings of light run across the floor from the engine, rim light flickers | Shake, tracking error |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sun low at the right | A cyan line follows the rocket, SIDEWAYS slides through the frame | Grid turns with the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Starfield | DROP IT title, the lower silhouette loses its rim light and falls | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wireframe globe, small sun behind it | Yellow ring fills behind the capsule, 7.8 KM/S in chrome | Locked |

## The look, as rules

- Purple to pink sky, yellow to magenta sun with horizontal cuts.
- Magenta grid with glow.
- Cyan accent text.
- 4 px RGB offset and scanlines.

## How it moves

The grid scrolls toward the camera at a constant speed. Add a tracking band that crosses every 4 s.

## Pitfalls

- Colour fringing hurts small text; apply it before the text layer.
- Keep contrast high.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/synthwave-vhs&play`
- **Render it again:** `node scripts/render-story.mjs synthwave-vhs --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Synthwave + VHS* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Synthwave + VHS" look from reel-skills.
Read styles/game-and-retro/synthwave-vhs/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The launch as the opening titles of a 1986 TV series recorded off air. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0d0430 sky top, #7a2bd6 violet, #ff2fa8 grid and left rim, #2ff3ff right rim and accent, #ffe14d sun top, #ff8a3c sun bottom.
Type: Heavy italic chrome titles with a horizon line in the letters. Captions in capitals, 44 px, glow in pink.
Light: The sun is behind everything, so the hull is nearly black with a pink rim on the left and a cyan rim on the right.
Material: Neon lines with a 12 px glow, then the tape: 4 px colour split, scanlines, noise strip at the bottom, tracking band every 4 s.
Camera: Grid scrolls toward the viewer at constant speed, the camera stays.
Transition: Tape glitch, 0.3 s.
Sound: Synth bed at 100 bpm with an arpeggio, tape hiss, sparkle on titles.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 synthwave
- its-applied-ai.com/r/styles #4 "Synthwave" (Three.js, https://github.com/mrdoob/three.js)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

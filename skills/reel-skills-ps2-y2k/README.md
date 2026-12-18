# PS2 / Y2K chrome

Liquid chrome, acid green, silver sparkles, a fake OS window and a bitmap title.

[![Storyboard of the rocket story in the PS2 / Y2K chrome look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/ps2-y2k.mp4)

**[Watch the 24 second example](../../../showcase/rocket/ps2-y2k.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · bitmap type (kit/pixel-font.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas gradients, or Three.js with an environment map |
| Cost | free, local |

**Use it when:** Early-web nostalgia, tech and gadget topics.
**Skip it when:** Anything serious or minimal.

## The idea

A launch operated from a year 2000 desktop. Every step is a dialog box, and the rocket obeys.

## Art direction

| Colour | Use |
|---|---|
| `#b8ff1f` | acid green |
| `#ff3fa4` | hot pink |
| `#2a6bff` | royal blue |
| `#f9fdff` | chrome light |
| `#0c1420` | chrome black band |
| `#9fc3e8` | chrome sky |

- **Type:** Bitmap captions in dark boxes; window text in Verdana with a gradient title bar.
- **Light:** A studio sky reflected in chrome: light sky, hard black horizon band, pale floor. The band slides while the rocket moves.
- **Material:** Liquid chrome as a six-stop gradient with a black band. Smoke is a chrome metaball puddle. White line grid floor, orbit rings as thin glass bands.
- **Camera:** Locked; the floor grid scrolls.
- **Transition:** Cut, windows open without animation.
- **Sound:** Pulse bed at 138 bpm, interface clicks, sparkle on glints.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pale blue sky, chrome rocket on the grid | WELCOME asks Destination? and orbit is typed | Grid scrolls slowly |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Lilac sky, open rocket with pink and blue tanks | LOADING... runs to 90%, PROPERTIES lists oxygen, fuel and all the rest | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pink sky | GAS.EXE shows down, ROCKET.EXE shows up, a chrome wave spreads over the floor | Locked, shake 5 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Mint sky | The slider in ROTATE is dragged from up to sideways and the rocket turns with it, leaving chrome echoes | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Blue sky | CONFIRM asks Delete stage_1?, after the click it reads DELETED, you are lighter now | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night blue grid, chrome Earth with green continents | ORBIT.SCR shows the speed, the capsule rides a green ring | Locked |

## The look, as rules

- Chrome = a 6-stop linear gradient with a black band.
- Acid green and hot pink accents.
- Grid floor in white lines on pale blue.

## How it moves

Chrome gradients scroll slowly over the object. Sparkles twinkle in a loop. Windows pop in with a hard cut.

## Pitfalls

- Do not smooth the OS window pixels.
- Keep sparkles small and few.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/ps2-y2k&play`
- **Render it again:** `node scripts/render-story.mjs ps2-y2k --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *PS2 / Y2K chrome* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "PS2 / Y2K chrome" look from reel-skills.
Read styles/game-and-retro/ps2-y2k/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A launch operated from a year 2000 desktop. Every step is a dialog box, and the rocket obeys. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #b8ff1f acid green, #ff3fa4 hot pink, #2a6bff royal blue, #f9fdff chrome light, #0c1420 chrome black band, #9fc3e8 chrome sky.
Type: Bitmap captions in dark boxes; window text in Verdana with a gradient title bar.
Light: A studio sky reflected in chrome: light sky, hard black horizon band, pale floor. The band slides while the rocket moves.
Material: Liquid chrome as a six-stop gradient with a black band. Smoke is a chrome metaball puddle. White line grid floor, orbit rings as thin glass bands.
Camera: Locked; the floor grid scrolls.
Transition: Cut, windows open without animation.
Sound: Pulse bed at 138 bpm, interface clicks, sparkle on glints.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: PS2
- its-applied-ai.com/r/styles #36 "PS2 Style" (paper plane world)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

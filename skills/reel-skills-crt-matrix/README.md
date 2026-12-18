# CRT matrix green

Digital rain behind, the subject built of bright characters, phosphor glow, scanlines.

[![Storyboard of the rocket story in the CRT matrix green look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/crt-matrix.mp4)

**[Watch the 24 second example](../../../showcase/rocket/crt-matrix.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas text grid |
| Cost | free, local |

**Use it when:** Hacking, code, systems, "behind the screen".
**Skip it when:** Friendly consumer topics.

## The idea

The terminal has been raining for years. Tonight the rain forms a picture.

## Art direction

| Colour | Use |
|---|---|
| `#010703` | glass |
| `#08521c` | far rain |
| `#109a36` | rain |
| `#2fe362` | picture |
| `#a8ffbf` | bright edge |
| `#eafff0` | key words |

- **Type:** Consolas 14 px cells with half-width katakana and digits. Caption in the same face, 44 px, in a thin frame.
- **Light:** Phosphor: bright cells bloom by 10 px, the upper part of the screen is slightly darker, one roll bar passes every 3 s.
- **Material:** Curved glass with rounded corners, scanlines at 4 px, 1 px of horizontal jitter.
- **Camera:** Locked, the monitor is the world.
- **Transition:** Signal loss for 0.26 s.
- **Sound:** Synth bed at 90 bpm, key clicks when characters lock.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket and a question mark out of characters on one ground line | Rain slows where the rocket is and locks from the top down | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Larger rocket, 90%, ten blocks | Blocks and tanks light up together | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Cloud masks left and right | Two arrows form, characters fall faster inside the flame | Roll bar jump at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Curved horizon of dense digits | The silhouette leans over a dotted path, three chevrons run right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Empty rain | The mask splits; characters of the lower part decay to dark green | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with continents as dark gaps, dotted ring | The capsule travels round, the number locks digit by digit | Locked |

## The look, as rules

- Only green on near-black.
- Monospace, 14 to 16 px.
- Scanlines plus a curved vignette.

## How it moves

Columns fall at different speeds; the subject characters flicker on a 3-frame loop.

## Pitfalls

- Use bold and glow, or it disappears on phone.
- Keep the rain dimmer than the subject.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/crt-matrix&play`
- **Render it again:** `node scripts/render-story.mjs crt-matrix --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *CRT matrix green* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "CRT matrix green" look from reel-skills.
Read styles/game-and-retro/crt-matrix/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The terminal has been raining for years. Tonight the rain forms a picture. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #010703 glass, #08521c far rain, #109a36 rain, #2fe362 picture, #a8ffbf bright edge, #eafff0 key words.
Type: Consolas 14 px cells with half-width katakana and digits. Caption in the same face, 44 px, in a thin frame.
Light: Phosphor: bright cells bloom by 10 px, the upper part of the screen is slightly darker, one roll bar passes every 3 s.
Material: Curved glass with rounded corners, scanlines at 4 px, 1 px of horizontal jitter.
Camera: Locked, the monitor is the world.
Transition: Signal loss for 0.26 s.
Sound: Synth bed at 90 bpm, key clicks when characters lock.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: terminal / matrix

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

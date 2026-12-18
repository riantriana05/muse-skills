# ASCII art

The frame converted to characters by brightness, one glyph per cell, light on black.

[![Storyboard of the rocket story in the ASCII art look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/ascii-art.mp4)

**[Watch the 24 second example](../../../showcase/rocket/ascii-art.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Pixel, dot & ASCII |
| Status | **showcase** · **inferred**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Canvas text, or video2ascii / glyphcast style tools |
| Cost | free, local |

**Use it when:** Developer, hacker and retro-computing topics.
**Skip it when:** Fast motion or fine detail.

## The idea

A film played in a terminal window. The shell asks, the picture answers.

## Art direction

| Colour | Use |
|---|---|
| `#05070b` | terminal |
| `#dfe8f4` | hull light |
| `#ff5a3c` | red |
| `#2fb4ff` | oxygen |
| `#ffa02e` | fuel and flame |
| `#7be07a` | prompt and land |
| `#ffd25e` | key words |

- **Type:** Consolas bold everywhere: 14.5 px for the picture, 30 px for the log, 42 px for captions.
- **Light:** The source scene has one strong key from the left and a weak blue rim, because only contrast survives as characters.
- **Material:** 90 x 91 cells of 8 x 14 px; brightness selects the glyph, colour stays per cell. 30% of the previous frame is mixed in so glyphs do not boil.
- **Camera:** The 3D camera of the source: dolly, push to the tanks, tilt with the rocket.
- **Transition:** Cut, the log types the next command.
- **Sound:** Chip bed at 96 bpm, very quiet, with key clicks while typing.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket and tower in characters | > find orbit is typed, answer ? how | Slow dolly |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Open hull, tanks fill with o and @ | > weigh rocket, 90% is built from the same characters | Push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Smoke as dense light glyphs over dark ground | > ignite, gas down, rocket up | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Black sky | > turn, the log prints the angle while the rocket leans | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Black sky with stray dots | > drop tank1, the lower part leaves, dropped. lighter | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with green # continents and blue * sea | > speed, the log counts to 7.8 km/s | Locked |

## The look, as rules

- A 70-character brightness ramp.
- Monospace bold, 13 px.
- Colour tint by brightness.

## How it moves

Convert each frame at 90 × 91 cells. Add a small temporal smoothing so glyphs do not boil.

## Pitfalls

- Bright subject on a dark background. Otherwise the whole frame is characters.
- The method is inferred.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=pixel-dot-ascii/ascii-art&play`
- **Render it again:** `node scripts/render-story.mjs ascii-art --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *ASCII art* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "ASCII art" look from reel-skills.
Read styles/pixel-dot-ascii/ascii-art/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A film played in a terminal window. The shell asks, the picture answers. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #05070b terminal, #dfe8f4 hull light, #ff5a3c red, #2fb4ff oxygen, #ffa02e fuel and flame, #7be07a prompt and land, #ffd25e key words.
Type: Consolas bold everywhere: 14.5 px for the picture, 30 px for the log, 42 px for captions.
Light: The source scene has one strong key from the left and a weak blue rim, because only contrast survives as characters.
Material: 90 x 91 cells of 8 x 14 px; brightness selects the glyph, colour stays per cell. 30% of the previous frame is mixed in so glyphs do not boil.
Camera: The 3D camera of the source: dolly, push to the tanks, tilt with the rocket.
Transition: Cut, the log types the next command.
Sound: Chip bed at 96 bpm, very quiet, with key clicks while typing.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- glyphcast, video2ascii (link only)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

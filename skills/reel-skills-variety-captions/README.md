# Variety-show captions

Huge rounded text with layered outlines, stickers, bursts and a sound-effect word.

[![Storyboard of the rocket story in the Variety-show captions look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/variety-captions.mp4)

**[Watch the 24 second example](../../../showcase/rocket/variety-captions.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas or CSS text-stroke layers |
| Cost | free, local |

**Use it when:** Reactions, comedy, anything where the caption IS the content.
**Skip it when:** Serious or premium topics.

## The idea

A Japanese variety show editor cuts a space documentary. The subtitle is the loudest thing on screen and it is always on the side of the rocket.

## Art direction

| Colour | Use |
|---|---|
| `#ff7ac0` | question pink |
| `#ffd97a` | full yellow |
| `#ffab8f` | ignition coral |
| `#9fd2ff` | sky blue |
| `#e2d6ff` | lilac |
| `#3a2358` | inner outline |

- **Type:** Arial Rounded / Arial Black. Fill, 10 px dark outline, 20 px white outline, soft shadow. The key word gets a two-tone gradient.
- **Light:** None. Pastel field with a moving polka dot.
- **Material:** Sticker look: white border on rocket, Earth and words.
- **Camera:** Locked; words wiggle by 2 degrees.
- **Transition:** Hard cut with a four-frame burst.
- **Sound:** Pulse bed at 128 bpm, boing or pop on every phrase.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pink dots, rocket with a small worried face | ORBIT?? bounces in, question marks pop on both sides | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow dots, open rocket | 90% swells with the tanks, FULL!! lands when they are full | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Coral burst rays | WHOOOSH!! stretches across the top, round clouds jump out | Shake 6 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue dots | The rocket leans and so does the word LEEEAN~, hearts mark the path, a triple arrow points right | Dots scroll left |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Lilac dots | POP! at the joint, the lower stage drifts with a small so light~ next to the other | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Mint dots, Earth with blushing cheeks | The capsule circles in a ring of hearts, YAY! bounces | Locked |

## The look, as rules

- Outline in two layers (dark inner, white outer).
- Gradient fill on the main word.
- Pastel dotted background.

## How it moves

Captions pop in with an overshoot, wiggle 2 degrees, and are replaced on the next phrase. Bursts flash for 4 frames.

## Pitfalls

- Do not stack more than two caption groups at once.
- Stay out of the platform UI zones.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/variety-captions&play`
- **Render it again:** `node scripts/render-story.mjs variety-captions --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Variety-show captions* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Variety-show captions" look from reel-skills.
Read styles/flat-and-sticker/variety-captions/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A Japanese variety show editor cuts a space documentary. The subtitle is the loudest thing on screen and it is always on the side of the rocket. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #ff7ac0 question pink, #ffd97a full yellow, #ffab8f ignition coral, #9fd2ff sky blue, #e2d6ff lilac, #3a2358 inner outline.
Type: Arial Rounded / Arial Black. Fill, 10 px dark outline, 20 px white outline, soft shadow. The key word gets a two-tone gradient.
Light: None. Pastel field with a moving polka dot.
Material: Sticker look: white border on rocket, Earth and words.
Camera: Locked; words wiggle by 2 degrees.
Transition: Hard cut with a four-frame burst.
Sound: Pulse bed at 128 bpm, boing or pop on every phrase.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 variety captions

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

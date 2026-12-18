# Kinetic type on black

Black canvas, huge type that lands word by word with the voice, one word in the accent colour.

[![Storyboard of the rocket story in the Kinetic type on black look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/kinetic-black.mp4)

**[Watch the 24 second example](../../../showcase/rocket/kinetic-black.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · word timestamps from your TTS or Whisper |
| Cost | free, local, CPU only |

**Use it when:** Talking-head-free explainers and hooks. The cheapest style that still feels edited.
**Skip it when:** Anything that needs a picture to make sense.

## The idea

The word does what it means. ROCKET is a rocket, DOWN slams down, DROP loses its letters, EARTH gets an orbit made of the word falling.

## Art direction

| Colour | Use |
|---|---|
| `#000000` | page |
| `#ffffff` | letters |
| `#ff4b2b` | everything that burns, drops or matters |
| `#6b6b70` | secondary |

- **Type:** Impact only, 46 to 330 px, letters stretched 1.35x wide in the stack so the column reads as a hull.
- **Light:** No light at all. White and orange type on pure black; contrast does the work of light.
- **Material:** Pure type and three triangles for nose and fins.
- **Camera:** Fixed view with a slow 2 % push per beat. Scale and position of the words create the depth.
- **Transition:** Hard cuts on the beat.
- **Sound:** Epic drums at 96 bpm, thud on every key word, boom on cuts.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Letter stack centre, black everywhere | Stack stands, a 360 px question mark slams in at the word orbit | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Stack left, 330 px number right | The lower letters fill with orange and grey from the bottom while the number counts to 90 | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | DOWN in 250 px across the frame | DOWN falls from above and squashes, the letters G A S pour from the stack, UP rises on both sides | Shake for half a second |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Stack on an arc from lower left to upper right | The whole word leans over 69 degrees, SIDEWAYS slides in with three ghost copies | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Stack centre, DROP tilted at the left | K E T fall and tumble out of frame, GO flickers where the second engine is, LIGHTER lands lower right | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | EARTH in the middle of a thin ring | The word falling repeats around the ring behind a small red triangle, the number lands on 7.8 | Slow 2 % push, hold |

## The look, as rules

- Pure black, two greys, one accent.
- Heavy condensed or grotesque face, 90 to 200 px.
- Maximum two lines of emphasis on screen at once.
- Keep text inside the safe area (top 14% and bottom 20% stay clear).

## How it moves

Each word enters at its timestamp (scale 0.9 → 1, opacity 0 → 1 in 4 to 6 frames). Earlier lines fade to 30%. A thin progress line runs along the bottom.

## Pitfalls

- If words and voice drift, regenerate timestamps. Do not nudge by hand.
- Do not animate every word differently. Pick one entrance and keep it.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/kinetic-black&play`
- **Render it again:** `node scripts/render-story.mjs kinetic-black --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Kinetic type on black* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Kinetic type on black" look from reel-skills.
Read styles/data-and-charts/kinetic-black/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The word does what it means. ROCKET is a rocket, DOWN slams down, DROP loses its letters, EARTH gets an orbit made of the word falling. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #000000 page, #ffffff letters, #ff4b2b everything that burns, drops or matters, #6b6b70 secondary.
Type: Impact only, 46 to 330 px, letters stretched 1.35x wide in the stack so the column reads as a hull.
Light: No light at all. White and orange type on pure black; contrast does the work of light.
Material: Pure type and three triangles for nose and fins.
Camera: Fixed view with a slow 2 % push per beat. Scale and position of the words create the depth.
Transition: Hard cuts on the beat.
Sound: Epic drums at 96 bpm, thud on every key word, boom on cuts.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- video-talkcraft (link only, license unclear)
- black-canvas kinetic type research notes

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

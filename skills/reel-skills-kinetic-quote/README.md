# Kinetic quote

A short quote set huge, one word in colour, a lower third with name and role.

[![Storyboard of the rocket story in the Kinetic quote look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/kinetic-quote.mp4)

**[Watch the 24 second example](../../../showcase/rocket/kinetic-quote.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · word timestamps |
| Cost | free, local |

**Use it when:** A strong sentence, an opening line, a real quotation with a source.
**Skip it when:** Long text.

## The idea

Words as actors. 90% fills up, DOWN falls, SIDEWAYS tips over, DROP IT drops, and the last sentence runs round the Earth.

## Art direction

| Colour | Use |
|---|---|
| `#12304a` | navy |
| `#b8321f` | brick red |
| `#f6ecd6` | cream |
| `#ffc629` | key word |

- **Type:** Impact, every line fitted to its own width, 90 to 260 px.
- **Light:** Flat colour, no light source. The yellow key word is the brightest thing on screen.
- **Material:** Flat colour, type only, plus one 60 px rocket as punctuation.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Whip, 0.28 s.
- **Sound:** Pulse bed at 112 bpm, a snap per line, a heavy thud for DOWN.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Navy: HOW DOES / A ROCKET / REACH / ORBIT? | Lines land with the voice, ORBIT? in yellow, small rocket beside REACH | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Navy: ABOUT / 90% / OF ITS WEIGHT IS / FUEL AND OXYGEN. | The number fills with yellow from its base and stops at nine tenths of its height | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red: GAS BLASTS / DOWN, / SO THE ROCKET / GOES UP. | DOWN falls from the top and squashes, the rocket leaves beside it | 8 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Navy: THEN IT / TIPS OVER, / TO RACE / SIDEWAYS. | TIPS OVER tilts, SIDEWAYS races in from the left | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Red: TANK EMPTY? / DROP IT. / LIGHTER IS FASTER. | DROP IT falls out of the frame, the italic line shoots in | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark navy with the Earth | AT 7.8 KM/S stands on top, the rest of the sentence runs round the planet | Slow 2 % push |

## The look, as rules

- Condensed heavy face, 96 px+.
- One accent colour on one word.
- Name card in cream with a dark accent bar.

## How it moves

Words land at their timestamp; the key word flashes to the accent colour; the lower third slides in.

## Pitfalls

- Do not invent quotations or people. Set your own script, or quote a real source and name it.
- Two effects on one line cancel each other. Only the key word acts.
- Check the reading order with the sound off: size pulls the eye before position does.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/kinetic-quote&play`
- **Render it again:** `node scripts/render-story.mjs kinetic-quote --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Kinetic quote* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Kinetic quote" look from reel-skills.
Read styles/ui-type-abstract/kinetic-quote/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Words as actors. 90% fills up, DOWN falls, SIDEWAYS tips over, DROP IT drops, and the last sentence runs round the Earth. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #12304a navy, #b8321f brick red, #f6ecd6 cream, #ffc629 key word.
Type: Impact, every line fitted to its own width, 90 to 260 px.
Light: Flat colour, no light source. The yellow key word is the brightest thing on screen.
Material: Flat colour, type only, plus one 60 px rocket as punctuation.
Camera: Fixed view with a slow 2 % push per beat.
Transition: Whip, 0.28 s.
Sound: Pulse bed at 112 bpm, a snap per line, a heavy thud for DOWN.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes G06

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

# Versus

Two sides, two colours, one metric at a time.

[![Storyboard of the rocket story in the Versus look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/versus.mp4)

**[Watch the 24 second example](../../../showcase/rocket/versus.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames (HTML + GSAP) |
| Cost | free, local |

**Use it when:** A against B comparisons with 3 metrics.
**Skip it when:** Comparing more than two things.

## The idea

A title fight. Every idea in the story is split into two corners of the ring.

## Art direction

| Colour | Use |
|---|---|
| `#ff5a36` | left corner |
| `#d93f1d` | left shade |
| `#2451e6` | right corner |
| `#1a3bb4` | right shade |
| `#111111` | divider and caption plates |
| `#ffd23f` | key words |

- **Type:** Arial Black capitals, headings scaled to fit each half, caption on black plates per line.
- **Light:** Flat colour on both halves and no shadow, so the two sides stay equal.
- **Material:** Full-bleed flat colour fields cut by a 12 px black diagonal.
- **Camera:** Fixed view with a slow 2 % push per beat. Halves slam in from both sides in 0.35 s.
- **Transition:** Whip pan, 0.34 s.
- **Sound:** Epic drums at 118 bpm, a go hit when the winner is clear.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | UP against ORBIT | Left a toy rocket hops and falls back, right the hero waits on its pad | Slow 2 % push after the slam |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | ROCKET against FUEL + OXYGEN | Left only an outline and a 10% meter, right two tanks fill and the meter reaches 90% | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | GAS equals ROCKET, badge shows an equals sign | Fat arrow down on the left through yellow puffs, fat arrow up on the right | Shake on ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | HEIGHT against SIDEWAYS | Left arrow creeps up, right arrow shoots right while the rocket leans over a dotted arc | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | EMPTY TANK against UPPER STAGE | Left stage goes dark and sinks, right stage lights and its meter fills | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | TOO SLOW against 7.8 KM/S | Left path falls back to the ground again and again, right path closes into a circle | Slow 2 % push, hold |

## The look, as rules

- Left and right are full-bleed colour fields.
- Subjects face each other.
- Three metrics maximum.

## How it moves

The split slides in. Metric bars fill alternately. The winner of each row flashes once.

## Pitfalls

- Use fair, sourced numbers. A versus video is a claim.
- Do not declare one overall winner unless the data does.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/versus&play`
- **Render it again:** `node scripts/render-story.mjs versus --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Versus* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Versus" look from reel-skills.
Read styles/data-and-charts/versus/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A title fight. Every idea in the story is split into two corners of the ring. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #ff5a36 left corner, #d93f1d left shade, #2451e6 right corner, #1a3bb4 right shade, #111111 divider and caption plates, #ffd23f key words.
Type: Arial Black capitals, headings scaled to fit each half, caption on black plates per line.
Light: Flat colour on both halves and no shadow, so the two sides stay equal.
Material: Full-bleed flat colour fields cut by a 12 px black diagonal.
Camera: Fixed view with a slow 2 % push per beat. Halves slam in from both sides in 0.35 s.
Transition: Whip pan, 0.34 s.
Sound: Epic drums at 118 bpm, a go hit when the winner is clear.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes: Versus Comparison

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

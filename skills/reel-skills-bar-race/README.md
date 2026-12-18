# Bar chart race

Bars overtake each other step by step while the year ticks as a huge ghost number.

[![Storyboard of the rocket story in the Bar chart race look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/bar-race.mp4)

**[Watch the 24 second example](../../../showcase/rocket/bar-race.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames (HTML + GSAP) · plain JS interpolation (D3 optional) |
| Cost | free, local, CPU only |

**Use it when:** Rankings over time: brands, countries, launches per agency.
**Skip it when:** Fewer than 3 entities or fewer than 6 time steps.

## The idea

Fuel, oxygen, weight, height and speed race toward 100%. Who leads tells you which part of the flight you are in.

## Art direction

| Colour | Use |
|---|---|
| `#f6f3ec` | paper |
| `#1c1b22` | ink and caption plate |
| `#ff8a2a` | fuel |
| `#38b6e8` | oxygen |
| `#7a5cff` | height |
| `#19b37b` | speed |
| `#e24a5a` | weight |

- **Type:** Arial Black for the mission clock (190 px at 13% opacity) and strip labels, Bahnschrift bold for bar labels and values.
- **Light:** None, flat print colour.
- **Material:** Bars are solid colour with a 12 px rounded end, each with one white pictogram.
- **Camera:** Fixed view with a slow 2 % push per beat. The strip on top works like a live feed.
- **Transition:** Hard cut. The race never stops, so a transition would break it.
- **Sound:** Pulse bass at 124 bpm, tick on key words, thud and white flash at staging.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Strip: rocket on a green start line, START left, ORBIT right. Five bars below | Fuel, oxygen and weight spring to 100%, height and speed sit at 0% | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Strip: rocket lying on its side, tanks open. Two big bars replace the race | Striped orange and blue bar grows to 90%, a black bar labelled the rocket itself stays at 10% | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Strip: pad with smoke, arrows down and up | Race clock starts at 0:00, fuel and oxygen begin to shrink | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Strip: dashed arc across a darkening sky | Height and speed climb, weight drops to second place | Slow 2 % push, bars glide past each other |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Strip: night sky, stages apart | Weight bar collapses on the flash, fuel bar refills because the full second stage takes over | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Strip: curved Earth with dashed orbit | Height and speed finish at 100% together, the speed bar gets a black outline and a 7.8 km/s badge | Slow 2 % push, hold at 9:00 |

## The look, as rules

- Maximum 6 bars on a phone.
- Colour by entity, never by rank.
- The value label rides the bar end.
- Year as a 25% opacity ghost number, bottom right.

## How it moves

Interpolate value and rank between keyframes with a cubic ease. Bars reorder with a vertical spring. The year steps forward on a fixed cadence of 0.5 to 0.8 s.

## Pitfalls

- Do not re-sort every frame. Interpolate rank, do not sort per frame, or bars jitter.
- More than about 12 steps in 15 s is unreadable.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/bar-race&play`
- **Render it again:** `node scripts/render-story.mjs bar-race --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Bar chart race* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Bar chart race" look from reel-skills.
Read styles/data-and-charts/bar-race/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Fuel, oxygen, weight, height and speed race toward 100%. Who leads tells you which part of the flight you are in. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f6f3ec paper, #1c1b22 ink and caption plate, #ff8a2a fuel, #38b6e8 oxygen, #7a5cff height, #19b37b speed, #e24a5a weight.
Type: Arial Black for the mission clock (190 px at 13% opacity) and strip labels, Bahnschrift bold for bar labels and values.
Light: None, flat print colour.
Material: Bars are solid colour with a 12 px rounded end, each with one white pictogram.
Camera: Fixed view with a slow 2 % push per beat. The strip on top works like a live feed.
Transition: Hard cut. The race never stops, so a transition would break it.
Sound: Pulse bass at 124 bpm, tick on key words, thud and white flash at staging.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- bar-chart-race pattern (D3 / Remotion / HyperFrames)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

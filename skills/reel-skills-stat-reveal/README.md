# Stat reveal

One giant number with a unit, backed by a crowd of icons that makes the scale physical.

[![Storyboard of the rocket story in the Stat reveal look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/stat-reveal.mp4)

**[Watch the 24 second example](../../../showcase/rocket/stat-reveal.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames (HTML + GSAP) |
| Cost | free, local |

**Use it when:** A single shocking figure.
**Skip it when:** Two or more competing numbers.

## The idea

A billboard that does arithmetic with rockets. A hundred tiny copies obey the number above them.

## Art direction

| Colour | Use |
|---|---|
| `#f4d03f` | field |
| `#1a1a1a` | number and crowd |
| `#e8402a` | fuel, flame, emphasis |
| `#1f6feb` | oxygen and sea |
| `#fffaf0` | the hero and land |

- **Type:** Impact number, 260 to 340 px, plain sentence in Segoe UI bold below it.
- **Light:** Flat poster colour, no light and no shadow.
- **Material:** Flat silkscreen colour. Crowd is solid black, only the hero has an outline and colour.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Posters rise, 0.3 s.
- **Sound:** Epic drums at 110 bpm, boom when the number lands.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | 200 km across the full width, hero on a line | Tiny rockets hop left and right of it | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | 90% over five rows of twenty | Rockets colour in one by one, red fuel and blue oxygen, ten stay black | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | UP over three rows of ten | Each rocket lights at its own moment and leaves, red arrows push down along the bottom | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Degrees counter to 62 | The crowd leans over in a wave from left to right | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | 2 becomes 1 | Every lower stage drops at once and tumbles, the upper halves climb | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | 7.8 over a blue globe | Twenty-four stages chase each other around the Earth, the hero leads | Slow 2 % push, hold |

## The look, as rules

- Number is at least 30% of the frame width.
- A plain-words comparison under the number.
- Icons are simple and all the same shape.

## How it moves

The number counts up with an ease-out and lands on a tiny overshoot. Icons fill rows left to right; the highlighted ones pop.

## Pitfalls

- The comparison must be checked and sourced.
- Do not let the counting animation run longer than the sentence that introduces it.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/stat-reveal&play`
- **Render it again:** `node scripts/render-story.mjs stat-reveal --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Stat reveal* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Stat reveal" look from reel-skills.
Read styles/data-and-charts/stat-reveal/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A billboard that does arithmetic with rockets. A hundred tiny copies obey the number above them. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f4d03f field, #1a1a1a number and crowd, #e8402a fuel, flame, emphasis, #1f6feb oxygen and sea, #fffaf0 the hero and land.
Type: Impact number, 260 to 340 px, plain sentence in Segoe UI bold below it.
Light: Flat poster colour, no light and no shadow.
Material: Flat silkscreen colour. Crowd is solid black, only the hero has an outline and colour.
Camera: Fixed view with a slow 2 % push per beat.
Transition: Posters rise, 0.3 s.
Sound: Epic drums at 110 bpm, boom when the number lands.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes: Crowd Statistic
- its-applied-ai: Stat Reveal

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

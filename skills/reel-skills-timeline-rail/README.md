# Timeline rail

A vertical rail where the current event glows and the others dim.

[![Storyboard of the rocket story in the Timeline rail look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/timeline-rail.mp4)

**[Watch the 24 second example](../../../showcase/rocket/timeline-rail.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames (HTML + GSAP) |
| Cost | free, local |

**Use it when:** Step-by-step sequences: countdowns, histories, checklists.
**Skip it when:** Events with no clear order.

## The idea

The launch as a railway line with six stations and a mission clock.

## Art direction

| Colour | Use |
|---|---|
| `#14110f` | page |
| `#211c18` | cards |
| `#f3e9dc` | ink |
| `#ff9d3d` | current station |
| `#8c7f70` | past and future |
| `#7cc8ff` | oxygen and window |

- **Type:** Consolas for clock times, Georgia for names, numbers and caption.
- **Light:** A soft halo around the current dot, nothing else.
- **Material:** Matte dark paper, 2 px card borders.
- **Camera:** The rail scrolls up one stop per beat, 0.6 s ease. A 2 % push runs under every beat.
- **Transition:** No cut: the scroll is the transition.
- **Sound:** Lo-fi at 84 bpm, tick per key word, soft snap per stop.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Station T-0:10, card with rocket and tower | Vapour drifts off the hull, five stations wait below | Scrolls in |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Station T-0:05, card cropped tight on the tanks | Levels rise, a 92 px number counts to 90% | Scrolls one stop |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Station T+0:00, card with pad | Smoke spreads along the card floor, orange arrow down, white arrow up | Scrolls one stop |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Station T+1:00, card with altitude rings | Rocket leans over along a dotted arc | Scrolls one stop |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Station T+3:47, rocket on a diagonal | Stages part, numerals 1 and 2 mark them | Scrolls one stop |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Station T+9:00, sepia Earth with orbit | Counter lands on 7.8, the rail ends here | Holds |

## The look, as rules

- Left rail, right-aligned time stamps in a monospace face.
- Current step is bigger and brighter.
- Maximum 6 visible steps.

## How it moves

The rail scrolls up one step per beat. The current dot pulses once on arrival. Past steps dim to 40%.

## Pitfalls

- Keep step text under 5 words.
- Do not scroll continuously. Step it.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/timeline-rail&play`
- **Render it again:** `node scripts/render-story.mjs timeline-rail --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Timeline rail* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Timeline rail" look from reel-skills.
Read styles/data-and-charts/timeline-rail/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The launch as a railway line with six stations and a mission clock. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #14110f page, #211c18 cards, #f3e9dc ink, #ff9d3d current station, #8c7f70 past and future, #7cc8ff oxygen and window.
Type: Consolas for clock times, Georgia for names, numbers and caption.
Light: A soft halo around the current dot, nothing else.
Material: Matte dark paper, 2 px card borders.
Camera: The rail scrolls up one stop per beat, 0.6 s ease. A 2 % push runs under every beat.
Transition: No cut: the scroll is the transition.
Sound: Lo-fi at 84 bpm, tick per key word, soft snap per stop.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes: timeline
- HyperFrames timeline block

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

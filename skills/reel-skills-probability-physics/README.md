# Probability & physics sim

Thousands of simulated paths fan out and the pile becomes the distribution.

[![Storyboard of the rocket story in the Probability & physics sim look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/probability-physics.mp4)

**[Watch the 24 second example](../../../showcase/rocket/probability-physics.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js + Rapier or matter.js · plain Canvas particles |
| Cost | free, local |

**Use it when:** Risk, randomness, "what are the odds" topics.
**Skip it when:** Anything that needs one exact number.

## The idea

Nothing is drawn, everything is counted. The rocket is a cloud of points and the answer appears as the one run that does not fall back.

## Art direction

| Colour | Use |
|---|---|
| `#07070d` | void |
| `#5a96ff` | ordinary runs |
| `#ffc04d` | the run that matters |
| `#4fc3ff` | oxygen |
| `#ff6b57` | nose and fins |
| `#6a7090` | notes |

- **Type:** Consolas, small notes top left, caption 43 px.
- **Light:** Additive blending: density is brightness.
- **Material:** 2 to 4 px square points and 2 px translucent lines.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Crossfade, 0.36 s.
- **Sound:** Pulse at 108 bpm, sparkle at 90%.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Scattered points over a dotted floor | 2600 points fall into place as the rocket | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Point rocket left, 10 x 10 grid right | Dots drop into the grid until 90 are coloured, the tanks inside light with them | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over a floor line | 2200 gas particles spray down and scatter off the ground, equal arrows up and down | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | One launch point at the lower left | 160 trajectories with different lean fan out, one yellow path carries the rocket | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Point cloud on a diagonal, two meters below | The lower half loses its shape and drifts off, the acceleration meter climbs | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with 260 shots from one mountain | Slow ones fall back and stack up in the histogram, one closes a circle and gets the last bar | Slow 2 % push, hold |

## The look, as rules

- Dark background, translucent paths with additive blending.
- One highlighted path in a warm colour.
- End on the histogram, not on the chaos.

## How it moves

Fixed-step simulation, drawn with motion trails. Slow the clock when the pile starts to form.

## Pitfalls

- Seed the random generator and use a fixed timestep, or every render differs.
- Cap path count so previews stay fast.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/probability-physics&play`
- **Render it again:** `node scripts/render-story.mjs probability-physics --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Probability & physics sim* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Probability & physics sim" look from reel-skills.
Read styles/data-and-charts/probability-physics/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Nothing is drawn, everything is counted. The rocket is a cloud of points and the answer appears as the one run that does not fall back. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #07070d void, #5a96ff ordinary runs, #ffc04d the run that matters, #4fc3ff oxygen, #ff6b57 nose and fins, #6a7090 notes.
Type: Consolas, small notes top left, caption 43 px.
Light: Additive blending: density is brightness.
Material: 2 to 4 px square points and 2 px translucent lines.
Camera: Fixed view with a slow 2 % push per beat.
Transition: Crossfade, 0.36 s.
Sound: Pulse at 108 bpm, sparkle at 90%.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai style list (Galton board / marble run entries)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

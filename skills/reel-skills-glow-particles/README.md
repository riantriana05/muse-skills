# Glow particles

Thousands of additive points that form the subject, with a spiral tail and bloom.

[![Storyboard of the rocket story in the Glow particles look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/glow-particles.mp4)

**[Watch the 24 second example](../../../showcase/rocket/glow-particles.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js points or Canvas additive blending |
| Cost | free, local |

**Use it when:** Science, energy, galaxy and atom topics.
**Skip it when:** Anything that needs crisp edges.

## The idea

Nothing is ever added or removed. The same points are dust, rocket, fuel, exhaust and planet.

## Art direction

| Colour | Use |
|---|---|
| `#04050f` | space |
| `#e8f6ff` | hull points |
| `#ff9a3d` | fuel, nose, fins |
| `#3ad0ff` | oxygen and land |
| `#4a5cff` | dust and sea |

- **Type:** Segoe UI Light for single words, bold 48 px captions.
- **Light:** Additive: where points overlap, it gets bright. A faint blue glow in the middle of the frame.
- **Material:** Soft dots of 2 to 8 px with a white core, each twinkling at its own rate.
- **Camera:** The body turns at 30 degrees per second, the frame is fixed.
- **Transition:** Cross-fade of 0.35 s; the points carry the move.
- **Sound:** Synth bed at 88 bpm, sparkles as points settle.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | A slowly turning dust disc | Points fly home over 40 frames and the rocket stands there, orbit? | Body turns |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Hull points thin out | Nine tenths of all points stream from both sides into two tanks, oxygen and fuel, 90% | Slow push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over an invisible floor | Half of the points pour out of the engine and spread on the floor, down and up | Rocket rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Dark space | Exhaust points stay behind as a twisting ribbon, sideways | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Rocket on a diagonal | The lower half dissolves into blue dust and sinks, the upper one burns on | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Points settle as continents and sea | One ninth becomes the ring, the capsule runs on it | Earth turns |

## The look, as rules

- Additive blending on near-black.
- 2 to 3 palette colours, colour means something (fuel, oxygen, structure).
- Keep every point alive through the whole film and move it to its next job instead of fading sets in and out.
- Blur pass for the bloom.
- Use a seed per point so the render is repeatable.

## How it moves

Particles drift into place from random positions over 40 frames, then shimmer.

## Pitfalls

- Seed the particles or each render will differ.
- Do not exceed ~15k particles for previews.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/glow-particles&play`
- **Render it again:** `node scripts/render-story.mjs glow-particles --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Glow particles* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Glow particles" look from reel-skills.
Read styles/ui-type-abstract/glow-particles/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Nothing is ever added or removed. The same points are dust, rocket, fuel, exhaust and planet. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #04050f space, #e8f6ff hull points, #ff9a3d fuel, nose, fins, #3ad0ff oxygen and land, #4a5cff dust and sea.
Type: Segoe UI Light for single words, bold 48 px captions.
Light: Additive: where points overlap, it gets bright. A faint blue glow in the middle of the frame.
Material: Soft dots of 2 to 8 px with a white core, each twinkling at its own rate.
Camera: The body turns at 30 degrees per second, the frame is fixed.
Transition: Cross-fade of 0.35 s; the points carry the move.
Sound: Synth bed at 88 bpm, sparkles as points settle.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: particles

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

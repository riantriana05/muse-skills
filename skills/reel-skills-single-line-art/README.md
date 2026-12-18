# Single line art

The whole picture is one hairline that never lifts; the dot at its end is the pen.

[![Storyboard of the rocket story in the Single line art look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/single-line-art.mp4)

**[Watch the 24 second example](../../../showcase/rocket/single-line-art.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · SVG path with stroke-dashoffset |
| Cost | free, local |

**Use it when:** Minimal, elegant, abstract concepts and transitions.
**Skip it when:** Busy information.

## The idea

One breath, one line. The pen never lifts for 24 seconds, so ground, rocket, smoke, flight and planet are the same thread.

## Art direction

| Colour | Use |
|---|---|
| `#0b0b0c` | page |
| `#f4f1ea` | line |
| `#ffcf7a` | pen glow and key words |

- **Type:** Segoe UI Light with wide tracking, 42 px. Numbers 60 px in the pen colour.
- **Light:** The only light is the gold glow at the tip of the pen.
- **Material:** 2.4 px line with round joins. No fills, no second line weight.
- **Camera:** Locked; the scenes slide left so the exit point meets the entry point.
- **Transition:** The frame pushes left by one page, 0.5 s, and the line continues across the seam.
- **Sound:** Soft lo-fi bed at 70 bpm, one chime when a shape closes.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Line runs in along the ground, climbs a zigzag tower at the left, comes back down and starts the rocket | The pen draws the hull clockwise and leaves along the ground | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same line, rocket larger with two boxes inside the body | The line dives into the hull, draws both tanks and their liquid levels without lifting | Locked, 90% fades in at the right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over a chain of loops | The loops of smoke are drawn left and right of the engine while the body lifts 60 px, small arrows mark both directions | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Ground at the left edge, long curve to the upper right | The curve itself becomes the rocket at its end | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | A slope entering left, rocket in two parts | Between the parts the line frays into a zigzag, then pulls straight and leaves to the upper right | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Line enters as the orbit, spirals in to draw the Earth and its continents | The capsule sits on the ring and moves with it | Locked, holds complete |

## The look, as rules

- Black, one off-white line at 2 to 3 px.
- One continuous path.
- Caption in a light weight, wide tracking.

## How it moves

The line draws at constant speed along one path. When it finishes a shape it keeps going into the next one. A glowing dot rides the head.

## Pitfalls

- If the path has to jump, you lose the style. Plan the route.
- Do not fill any shape.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/single-line-art&play`
- **Render it again:** `node scripts/render-story.mjs single-line-art --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Single line art* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Single line art" look from reel-skills.
Read styles/paper-and-print/single-line-art/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: One breath, one line. The pen never lifts for 24 seconds, so ground, rocket, smoke, flight and planet are the same thread. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0b0b0c page, #f4f1ea line, #ffcf7a pen glow and key words.
Type: Segoe UI Light with wide tracking, 42 px. Numbers 60 px in the pen colour.
Light: The only light is the gold glow at the tip of the pen.
Material: 2.4 px line with round joins. No fills, no second line weight.
Camera: Locked; the scenes slide left so the exit point meets the entry point.
Transition: The frame pushes left by one page, 0.5 s, and the line continues across the seam.
Sound: Soft lo-fi bed at 70 bpm, one chime when a shape closes.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 line art

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

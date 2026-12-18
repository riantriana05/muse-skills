# Math lecture

Equation, curve and construction lines drawn like a short proof.

[![Storyboard of the rocket story in the Math lecture look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/math-manim.mp4)

**[Watch the 24 second example](../../../showcase/rocket/math-manim.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | Manim · HyperFrames + KaTeX |
| Cost | free, local, CPU only |

**Use it when:** Physics, finance maths, short proofs, anything with a formula behind it.
**Skip it when:** Audiences who skim past formulas, unless the formula is the hook.

## The idea

A lecture that derives the story. Each quantity keeps one colour for the whole video.

## Art direction

| Colour | Use |
|---|---|
| `#101114` | board |
| `#f2f2ee` | ink |
| `#f5c542` | mass |
| `#58c4dd` | velocity |
| `#83c167` | thrust |
| `#fc6255` | gas and gravity |

- **Type:** Cambria italic for variables, 52 to 84 px, subscripts at 45%.
- **Light:** No light source. Thin coloured strokes on near black, the way a lecture animation looks.
- **Material:** Thin outlines, 3 to 6 px, drawn on by length.
- **Camera:** Fixed view of the board with a slow 2 % push per beat.
- **Transition:** Crossfade, 0.4 s.
- **Sound:** Quiet lo-fi at 78 bpm, soft boom at ignition.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Axes x and h, rocket outline at the origin | Outline draws itself, dashed line h = ?, then v = ? | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket left, fraction right | Fuel mass over total mass, value counts to 0.90 and gets a box | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Vertical axis through the rocket | Two equal vectors grow in opposite directions, the equation writes itself on top | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Arc in the first quadrant | Velocity splits into two components that trade length as theta grows | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Rocket on its side above a mass-time graph | The graph steps down at the red dot, a = F / m gets one arrow up and one down | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth as a thin circle inside a dashed orbit | Tangent v and inward g turn with the stage, v lands on 7.8 km/s | Slow 2 % push, hold |

## The look, as rules

- Near-black background, serif for maths, one colour per concept.
- Dashed construction lines, small point labels.
- Never more than one equation on screen.

## How it moves

Write the axes, Create the curve, then highlight terms of the equation in colour as the narration says them.

## Pitfalls

- Colour-code once and keep it for the whole video.
- Big text only. A phone is not a whiteboard.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/math-manim&play`
- **Render it again:** `node scripts/render-story.mjs math-manim --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Math lecture* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Math lecture" look from reel-skills.
Read styles/data-and-charts/math-manim/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A lecture that derives the story. Each quantity keeps one colour for the whole video. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #101114 board, #f2f2ee ink, #f5c542 mass, #58c4dd velocity, #83c167 thrust, #fc6255 gas and gravity.
Type: Cambria italic for variables, 52 to 84 px, subscripts at 45%.
Light: No light source. Thin coloured strokes on near black, the way a lecture animation looks.
Material: Thin outlines, 3 to 6 px, drawn on by length.
Camera: Fixed view of the board with a slow 2 % push per beat.
Transition: Crossfade, 0.4 s.
Sound: Quiet lo-fi at 78 bpm, soft boom at ignition.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Manim
- iart-ai/motion-skills (MIT)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

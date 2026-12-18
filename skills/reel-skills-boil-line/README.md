# Boiling line

Hand-drawn outlines that wobble every frame over flat colour that sits slightly off the ink.

[![Storyboard of the rocket story in the Boiling line look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/boil-line.mp4)

**[Watch the 24 second example](../../../showcase/rocket/boil-line.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas path jitter at 8 to 12 fps |
| Cost | free, local |

**Use it when:** Playful, handmade explainers and kids content.
**Skip it when:** Any scene that needs a steady, calm read.

## The idea

Margin doodles of someone bored in physics class who ends up explaining orbit correctly.

## Art direction

| Colour | Use |
|---|---|
| `#fbf7ec` | ruled paper |
| `#26242b` | ink |
| `#f0705a` | rocket red |
| `#8fc9e8` | oxygen and water |
| `#ffd567` | sun and fuel |
| `#a9cf8a` | grass |

- **Type:** Segoe Print, 45 px caption with a paper-coloured outline. Notes are written beside things and followed by an arrow.
- **Light:** None. A flat tint sits 6 to 8 px off the line, like a marker used in a hurry.
- **Material:** Ink line of 3 to 5 px, two passes per shape. The points are re-seeded 8 times per second, so everything breathes while the timing stays at 30 fps.
- **Camera:** Locked page.
- **Transition:** The notebook page flips over, 0.5 s.
- **Sound:** Lo-fi bed at 104 bpm, pencil ticks on notes, a boing when faces react.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Grass line, rocket in the middle, tiny stick person at the far left looking up, smiling sun | The note up there? is written and its arrow grows toward the sky | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket enlarged and open, 90% inside a scribbled oval | Two tanks fill, arrows from the words oxygen and fuel land on them | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Grass again, sun with an open mouth | Round scribbled clouds puff out, red down! and green up! arrows draw in opposite directions | Locked, whole page jumps 4 px at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two clouds and small star marks | Rocket leans along a dashed red path, the note that way! gets a long arrow | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Empty page with a few stars | The lower part drifts off with a small bye!, the upper part lights its engine | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with a calm smile in the centre, speed written on top | Rocket goes round on a red dashed ring, the eyes of the Earth follow it | Locked |

## The look, as rules

- Line weight varies 3 to 5 px.
- Colour is offset from the line by about 8 px.
- Three line passes per shape at 65% opacity for the sketchy look.

## How it moves

Re-seed the jitter every 3 or 4 frames (8 to 10 fps look) while the rest of the animation runs at 30 fps.

## Pitfalls

- Jitter every frame at 30 fps looks like a bug. Quantise it.
- Keep the jitter amplitude under 3 px for text.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/boil-line&play`
- **Render it again:** `node scripts/render-story.mjs boil-line --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Boiling line* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Boiling line" look from reel-skills.
Read styles/paper-and-print/boil-line/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Margin doodles of someone bored in physics class who ends up explaining orbit correctly. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #fbf7ec ruled paper, #26242b ink, #f0705a rocket red, #8fc9e8 oxygen and water, #ffd567 sun and fuel, #a9cf8a grass.
Type: Segoe Print, 45 px caption with a paper-coloured outline. Notes are written beside things and followed by an arrow.
Light: None. A flat tint sits 6 to 8 px off the line, like a marker used in a hurry.
Material: Ink line of 3 to 5 px, two passes per shape. The points are re-seeded 8 times per second, so everything breathes while the timing stays at 30 fps.
Camera: Locked page.
Transition: The notebook page flips over, 0.5 s.
Sound: Lo-fi bed at 104 bpm, pencil ticks on notes, a boing when faces react.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 #01 boil line

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

---
name: reel-skills-boil-line
description: Boiling line look for vertical (9:16) video. Hand-drawn outlines that wobble every frame over flat colour that sits slightly off the ink. Good for: Playful, handmade explainers and kids content. Not for: Any scene that needs a steady, calm read.
---

# Boiling line

Hand-drawn outlines that wobble every frame over flat colour that sits slightly off the ink.

- **Use it when:** Playful, handmade explainers and kids content.
- **Skip it when:** Any scene that needs a steady, calm read.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Line weight varies 3 to 5 px.
- Colour is offset from the line by about 8 px.
- Three line passes per shape at 65% opacity for the sketchy look.

## How it moves
Re-seed the jitter every 3 or 4 frames (8 to 10 fps look) while the rest of the animation runs at 30 fps.

## How the example tells a story in this look
Idea: Margin doodles of someone bored in physics class who ends up explaining orbit correctly.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Grass line, rocket in the middle, tiny stick person at the far left looking up, smiling sun | The note up there? is written and its arrow grows toward the sky | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket enlarged and open, 90% inside a scribbled oval | Two tanks fill, arrows from the words oxygen and fuel land on them | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Grass again, sun with an open mouth | Round scribbled clouds puff out, red down! and green up! arrows draw in opposite directions | Locked, whole page jumps 4 px at ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two clouds and small star marks | Rocket leans along a dashed red path, the note that way! gets a long arrow | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Empty page with a few stars | The lower part drifts off with a small bye!, the upper part lights its engine | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with a calm smile in the centre, speed written on top | Rocket goes round on a red dashed ring, the eyes of the Earth follow it | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas path jitter at 8 to 12 fps.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Jitter every frame at 30 fps looks like a bug. Quantise it.
- Keep the jitter amplitude under 3 px for text.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

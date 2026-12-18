---
name: reel-skills-single-line-art
description: Single line art look for vertical (9:16) video. The whole picture is one hairline that never lifts; the dot at its end is the pen. Good for: Minimal, elegant, abstract concepts and transitions. Not for: Busy information.
---

# Single line art

The whole picture is one hairline that never lifts; the dot at its end is the pen.

- **Use it when:** Minimal, elegant, abstract concepts and transitions.
- **Skip it when:** Busy information.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Black, one off-white line at 2 to 3 px.
- One continuous path.
- Caption in a light weight, wide tracking.

## How it moves
The line draws at constant speed along one path. When it finishes a shape it keeps going into the next one. A glowing dot rides the head.

## How the example tells a story in this look
Idea: One breath, one line. The pen never lifts for 24 seconds, so ground, rocket, smoke, flight and planet are the same thread.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Line runs in along the ground, climbs a zigzag tower at the left, comes back down and starts the rocket | The pen draws the hull clockwise and leaves along the ground | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same line, rocket larger with two boxes inside the body | The line dives into the hull, draws both tanks and their liquid levels without lifting | Locked, 90% fades in at the right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Rocket over a chain of loops | The loops of smoke are drawn left and right of the engine while the body lifts 60 px, small arrows mark both directions | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Ground at the left edge, long curve to the upper right | The curve itself becomes the rocket at its end | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | A slope entering left, rocket in two parts | Between the parts the line frays into a zigzag, then pulls straight and leaves to the upper right | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Line enters as the orbit, spirals in to draw the Earth and its continents | The capsule sits on the ring and moves with it | Locked, holds complete |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; SVG path with stroke-dashoffset.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- If the path has to jump, you lose the style. Plan the route.
- Do not fill any shape.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

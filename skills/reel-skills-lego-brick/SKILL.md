---
name: reel-skills-lego-brick
description: Brick toy look for vertical (9:16) video. Everything built from studded bricks and plates, glossy plastic, on a baseplate. Good for: Playful explainers, build-up stories. Not for: Organic subjects.
---

# Brick toy

Everything built from studded bricks and plates, glossy plastic, on a baseplate.

- **Use it when:** Playful explainers, build-up stories.
- **Skip it when:** Organic subjects.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f2f1ea` | white bricks |
| `#cf1f22` | red |
| `#1463b8` | sea and Earth |
| `#f6c518` | yellow |
| `#23242a` | black rings |
| `#2f9a44` | land and baseplate |
| `#2e9bff` | clear blue |
| `#ff7a1a` | clear orange |

- **Type:** Arial Black on printed tile shapes; captions white with a dark outline, 48 px.
- **Light:** Warm key from the upper left with a soft shadow, pale sky fill, a small highlight on every stud.
- **Material:** ABS plastic at roughness 0.28 with a thin gap between bricks. Studs on every top face. No brand name on the studs.
- **Camera:** 35 degree lens at toy height, small pushes. A 2 % push runs under every beat.
- **Transition:** Cut, then the new set snaps together.
- **Sound:** Pulse bed at 120 bpm, a click per layer that rises in pitch with height.

## The look (keep these in every scene, not only the first)
- Glossy plastic (roughness 0.28).
- Studs on every top.
- Primary colours.
- Baseplate grid.
- Every landing makes a short click plus a soft thud; building bottom-up makes the clicks rise in pitch with height.
- Studs are instanced cylinders. Several hundred bricks stay smooth that way.
- End with a three-beep countdown and a lift-off: the finished toy is the payoff.

## How it moves
Bricks fall in and snap one by one from the bottom up with a tiny bounce; the build-up is the animation.

## How the example tells a story in this look
Idea: You could build this. Fuel is translucent round plates, staging is the click of two parts coming apart.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Green baseplate, red lattice tower, small truck | The rocket assembles in 20 layers while a STEP counter runs | Slow 2 % push, then a 2 unit push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow room, rocket close up | The front bricks fly off, clear blue and orange rounds stack up inside to nine tenths | Push from 27 to 18 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Baseplate again | Round bricks tumble out as smoke, tags DOWN and UP clip on | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue sea of studs, brick clouds | White single bricks mark the path behind the rocket | Follows to the right |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Night, loose studs as stars | CLICK! - the stages separate at the black plate, bricks rattle | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth built in layers with studs, ring of yellow bricks | The upper stage rides the ring | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (instanced boxes + cylinders); Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Use instancing or previews become slow.
- Do not use real brand names or logos.
- A silent build-up feels dead. Put the snap sounds on the same frames as the landings.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

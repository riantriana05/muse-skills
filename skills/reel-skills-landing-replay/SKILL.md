---
name: reel-skills-landing-replay
description: Event replay look for vertical (9:16) video. A low-detail 3D reconstruction: the path as a dotted line, ghost positions at fixed intervals, a replay HUD. Good for: Incident reconstructions, sports plays, "how it unfolded". Not for: Content that must look photographic.
---

# Event replay

A low-detail 3D reconstruction: the path as a dotted line, ghost positions at fixed intervals, a replay HUD.

- **Use it when:** Incident reconstructions, sports plays, "how it unfolded".
- **Skip it when:** Content that must look photographic.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#0e1a24` | space |
| `#35e0ff` | path and ghosts |
| `#ffa53c` | fuel and dropped stage |
| `#ff4a4a` | target ring |
| `#dfe7ee` | solid craft |
| `#5b7085` | grid |

- **Type:** Consolas 22 to 30 px for the HUD, Segoe UI bold for captions.
- **Light:** Neutral key on the solid craft only. Wireframes are unlit.
- **Material:** Plain matte low-poly body, 1.5 px wireframes, grid floor of 2 units.
- **Camera:** Free analyst camera: jumps to the best angle for each question, then moves slowly. A 2 % push runs under every beat.
- **Transition:** Cut, the scrub bar jumps to the next mark.
- **Sound:** Pulse bed at 104 bpm, a tick per ghost.

## The look (keep these in every scene, not only the first)
- Wireframe ghosts, solid hero.
- Cyan path, red target ring.
- Monospace HUD.

## How it moves
The playhead moves along the path; ghosts appear at each interval; the HUD values tick.

## How the example tells a story in this look
Idea: Post-flight review. The distance between ghosts is the argument: wider gaps mean faster.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Grid, wire tower, solid rocket, red ring far above | The ring is marked target: orbit ?, the scrub bar starts at PAD | Slow orbit |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer | Hull turns transparent, tanks fill, panel FUEL+OXYGEN 90% | Push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back | Note 1 ghost = 0.4 s; ghosts pile up at first, then spread; GAS down, ROCKET up | Rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Side view | A fan shows the tilt angle, ghosts follow the bend | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two craft | Amber ghosts fall with the empty tank, cyan ghosts get wider: wider gaps = faster | Pulls back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wire Earth, red ring | The craft locks on the ring, TARGET REACHED | Slow orbit |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js; HyperFrames for the HUD.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Mark reconstructions as reconstructions. Do not imply real footage.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

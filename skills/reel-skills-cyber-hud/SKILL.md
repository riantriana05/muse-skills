---
name: reel-skills-cyber-hud
description: Cyber HUD look for vertical (9:16) video. Neon wireframe subject, target-lock brackets, radar sweep, one large readout, a faint grid. Good for: Security, AI, defence-flavoured tech topics. Not for: Warm human stories.
---

# Cyber HUD

Neon wireframe subject, target-lock brackets, radar sweep, one large readout, a faint grid.

- **Use it when:** Security, AI, defence-flavoured tech topics.
- **Skip it when:** Warm human stories.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#03080c` | background |
| `#34f0ff` | wireframe and frames |
| `#ff2f4b` | alarm red, once per beat |
| `#ffb13b` | fuel and flame |
| `#a9dbe2` | small text |

- **Type:** Cascadia Mono in capitals: 30 px tags, 66 px readout, 40 px captions on a dark strip.
- **Light:** Only the lines emit light; bloom of 12 px. Hidden lines are drawn at 20%.
- **Material:** Hull as 13 rings and 12 ribs from a true 3D projection, scanlines at 18%.
- **Camera:** The model turns at 40 degrees per second, the frame is fixed.
- **Transition:** Cut with a re-lock: brackets fly in and settle in 0.28 s.
- **Sound:** Synth bed at 112 bpm, blips for scans, a snap for each lock.

## The look (keep these in every scene, not only the first)
- Cyan on near-black with one alarm red, used once per beat.
- At most four instruments on screen: body, lock, readout, radar. Cut everything that only decorates.
- Monospace labels in uppercase, nothing under 26 px.
- Hidden lines at 20% so the body keeps its volume.
- Scanlines at 18%.

## How it moves
The scan line draws the body, brackets snap in and settle, the radar sweeps and dots fade behind it. The readout changes only when the picture does.

## How the example tells a story in this look
Idea: The system was told to find orbit. It scans, locks, tracks and reports, and it uses red only for what matters now.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty grid, radar at the upper right | A scan line rises and draws the wireframe, brackets lock ROCKET, the radar finds ORBIT ? | Model turns |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Larger body, lock on the lower half in red | Amber and cyan rings stack up in the tanks, readout 90% OF WEIGHT | Slow turn |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Body over a ground line | Amber sparks fall, GAS in red down, ROCKET in cyan up | Body rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Body in the centre of an artificial horizon | The horizon ladder rolls, a red needle runs along the arc, readout in degrees | Horizon turns with the body |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Body on a diagonal | The lower part turns red and is tagged EMPTY, the upper part LIGHTER | Two locks drift apart |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wire Earth with coast lines | Path drawn round it, at full speed it turns red and locks ORBIT | Earth turns |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas or SVG.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- HUD clutter kills readability. Use at most 4 elements.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

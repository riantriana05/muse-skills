---
name: reel-skills-city-night-glow
description: City night glow look for vertical (9:16) video. Dark towers with lit windows, a halo bloom, one bright trail climbing into the sky. Good for: Cities, tech, nightlife, urban stories. Not for: Anything needing daylight clarity.
---

# City night glow

Dark towers with lit windows, a halo bloom, one bright trail climbing into the sky.

- **Use it when:** Cities, tech, nightlife, urban stories.
- **Skip it when:** Anything needing daylight clarity.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#03050f` | night |
| `#1b2244` | towers |
| `#ffd9a0` | warm windows |
| `#8ec9ff` | cool windows |
| `#ff9a3c` | launch light and trail |
| `#e2543f` | rocket red |

- **Type:** Segoe UI Semibold, 48 px captions, key words amber.
- **Light:** Two searchlights, then the engine: at ignition it lights smoke, quay and facades in amber; the Earth has a blue rim.
- **Material:** Windows in two colours with 8% flicker, bloom only from true light sources, black water that mirrors everything with ripples.
- **Camera:** Locked tripod across the bay, as a long exposure demands.
- **Transition:** Fade, 0.5 s.
- **Sound:** Synth bed at 80 bpm, distant rumble that arrives late.

## The look (keep these in every scene, not only the first)
- Windows in two warm and cool colours.
- Bloom at low opacity only.
- Fog matches the sky.

## How it moves
Slow push up the street. Windows flicker occasionally. The bright trail climbs.

## How the example tells a story in this look
Idea: A single photograph with the shutter left open. Light is the only actor.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Skyline, rocket lit by two beams, reflection in the water | Beams cross on the nose, windows switch | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | One facade of 17 x 26 windows fills the frame | Windows switch on as a drawing of the open rocket, cyan and yellow floors climb to 90% | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Skyline again | Amber light spreads from the pad over city and water | Locked, no shake: the light is the event |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same place | The rocket is only a line of fire that climbs and bends, up and sideways at its sides | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Above the clouds, the city is a red glow below | A flash at the joint, the line continues thinner | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night side of the Earth with city lights | A long amber arc grows round it behind the capsule | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: Three.js or Blender; bloom as a blurred additive pass.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Too much bloom blows out the whole frame.
- Keep glows additive, small and layered.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-process-3d-host
description: Glowing process + host look for vertical (9:16) video. A translucent sphere with a tiny model inside, a backlit stage; a host sits in a corner and captions highlight per word. Good for: How something is made: factories, materials, assembly. Not for: Abstract topics.
---

# Glowing process + host

A translucent sphere with a tiny model inside, a backlit stage; a host sits in a corner and captions highlight per word.

- **Use it when:** How something is made: factories, materials, assembly.
- **Skip it when:** Abstract topics.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#05070f` | stage |
| `#3a57c8` | blue key |
| `#ff7a4d` | warm rim |
| `#eef2fb` | model |
| `#8fb4ff` | orbit |
| `#ffc06a` | labels |

- **Type:** Segoe UI. STEP n OF 6 in grey capitals, step title in white, caption 50 px with the spoken word lit.
- **Light:** Blue key from the left, warm rim from the right, black surroundings; the model has its own small light inside the ball.
- **Material:** Clear glass with thickness and a coloured edge, satin plinth, soft plastic host.
- **Camera:** The stage stays in one position with a 2 degree drift and a slow 2 % push, so steps can be compared.
- **Transition:** Fade of the ball content only, 0.3 s; stage and host stay.
- **Sound:** Pulse bed at 92 bpm, a chime per step.

## The look (keep these in every scene, not only the first)
- Dark stage, one blue key, one warm rim.
- Glass with transmission and thickness.
- Step label in light grey.

## How it moves
The inner object assembles in 3 steps; the glass glints; captions light up word by word.

## How the example tells a story in this look
Idea: A science show with one prop. The glass ball is the laboratory, the host is the size of the viewer.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Glass ball on a plinth, model rocket inside, host at the lower left | The host looks at the ball and raises an arm | Drift |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same stage | Rocket front opens, levels climb, 90% stands left of it | Drift |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same stage | Smoke fills the bottom of the ball and stays inside the glass | Drift |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same stage | The model leans over in the ball, smoke trails behind it | Drift |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Same stage | The empty stage drops to the floor of the ball, label empty | Drift |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | The ball now holds the Earth | The upper stage circles outside the glass, the host follows it with its head | Drift |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js or Blender; reel-skills-host-corner and reel-skills-word-highlight-caption skills.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Transmission is heavy. Render at half size and upscale if needed.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

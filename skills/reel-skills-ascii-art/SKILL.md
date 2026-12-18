---
name: reel-skills-ascii-art
description: ASCII art look for vertical (9:16) video. The frame converted to characters by brightness, one glyph per cell, light on black. Good for: Developer, hacker and retro-computing topics. Not for: Fast motion or fine detail.
---

# ASCII art

The frame converted to characters by brightness, one glyph per cell, light on black.

- **Use it when:** Developer, hacker and retro-computing topics.
- **Skip it when:** Fast motion or fine detail.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#05070b` | terminal |
| `#dfe8f4` | hull light |
| `#ff5a3c` | red |
| `#2fb4ff` | oxygen |
| `#ffa02e` | fuel and flame |
| `#7be07a` | prompt and land |
| `#ffd25e` | key words |

- **Type:** Consolas bold everywhere: 14.5 px for the picture, 30 px for the log, 42 px for captions.
- **Light:** The source scene has one strong key from the left and a weak blue rim, because only contrast survives as characters.
- **Material:** 90 x 91 cells of 8 x 14 px; brightness selects the glyph, colour stays per cell. 30% of the previous frame is mixed in so glyphs do not boil.
- **Camera:** The 3D camera of the source: dolly, push to the tanks, tilt with the rocket.
- **Transition:** Cut, the log types the next command.
- **Sound:** Chip bed at 96 bpm, very quiet, with key clicks while typing.

## The look (keep these in every scene, not only the first)
- A 70-character brightness ramp.
- Monospace bold, 13 px.
- Colour tint by brightness.

## How it moves
Convert each frame at 90 × 91 cells. Add a small temporal smoothing so glyphs do not boil.

## How the example tells a story in this look
Idea: A film played in a terminal window. The shell asks, the picture answers.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rocket and tower in characters | > find orbit is typed, answer ? how | Slow dolly |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Open hull, tanks fill with o and @ | > weigh rocket, 90% is built from the same characters | Push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Smoke as dense light glyphs over dark ground | > ignite, gas down, rocket up | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Black sky | > turn, the log prints the angle while the rocket leans | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Black sky with stray dots | > drop tank1, the lower part leaves, dropped. lighter | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with green # continents and blue * sea | > speed, the log counts to 7.8 km/s | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Canvas text, or video2ascii / glyphcast style tools.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Bright subject on a dark background. Otherwise the whole frame is characters.
- The method is inferred.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. Verify on a short test clip first.

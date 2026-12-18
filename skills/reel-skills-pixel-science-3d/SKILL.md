---
name: reel-skills-pixel-science-3d
description: Pixel science 3D look for vertical (9:16) video. A small 3D render snapped to a 16-colour palette, with one pixel gauge per step and a typed subtitle. Good for: Science and machines (engines, rockets, circuits) with a gamer feel. Not for: Fine detail.
---

# Pixel science 3D

A small 3D render snapped to a 16-colour palette, with one pixel gauge per step and a typed subtitle.

- **Use it when:** Science and machines (engines, rockets, circuits) with a gamer feel.
- **Skip it when:** Fine detail.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#1a1c3a` | paper dark |
| `#2b3166` | grid |
| `#f2f5e6` | hull |
| `#d0453c` | red |
| `#f08a3a` | fuel |
| `#4f8fd6` | oxygen |
| `#ffd35a` | values |
| `#9fd46a` | land |

- **Type:** Bitmap font at 4 px per dot for text and 8 to 12 px for values; step header in a frame.
- **Light:** One hard sun with a hard shadow, so dithering has a clear edge to describe.
- **Material:** 16 fixed colours with an ordered dither; model with 20 sides and no textures.
- **Camera:** Turntable at 45 degrees per second, 34 degree lens; a push only for the tanks.
- **Transition:** Blinds in 8 px steps, 0.35 s.
- **Sound:** Chip bed at 100 bpm, quiet ticks for the typed subtitle, coin for values.

## The look (keep these in every scene, not only the first)
- Render at 180 x 320 and scale by exactly 4, so every pixel is square.
- Palette quantise with an ordered dither, using one hard light.
- HUD and text sit on the same pixel grid.
- One instrument per step, and it shows a value the picture also shows.

## How it moves
The model turns slowly; gauges tick; particles are single pixels; the subtitle types.

## How the example tells a story in this look
Idea: A lab film from a 16-colour workstation. One model, one instrument, one fact per step.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | STEP 1/6 THE QUESTION, model on a round plate | The turntable runs, a dotted line leads to ORBIT? | Turntable |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | STEP 2/6 WHAT IS INSIDE, front removed | Two bar gauges and both tanks climb together, 90% OF WEIGHT | Push from 33 to 25 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | STEP 3/6 PUSH | Square particles fall, GAS with an arrow down, ROCKET with an arrow up | Rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | STEP 4/6 TIP OVER, dotted path | A needle instrument TILT follows the model, value in degrees | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | STEP 5/6 LET GO | EMPTY sticks to the falling stage, the SPEED needle moves | Pulls back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | STEP 6/6 KEEP FALLING, Earth with a yellow ring | The upper stage circles, 7.8 KM/S | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js small render target + palette quantiser; HUD drawn in the low-res buffer.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- The method is inferred from reference reels. Test it on your own scene.
- Integer scale only.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. Verify on a short test clip first.

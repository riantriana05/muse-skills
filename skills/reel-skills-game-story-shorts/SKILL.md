---
name: reel-skills-game-story-shorts
description: Voxel game shorts look for vertical (9:16) video. Voxel world of cubes with per-block colour noise and chunky outlined HUD text. Good for: Story shorts set in blocky game worlds. Not for: Brand-sensitive content. Do not use real game assets.
---

# Voxel game shorts

Voxel world of cubes with per-block colour noise and chunky outlined HUD text.

- **Use it when:** Story shorts set in blocky game worlds.
- **Skip it when:** Brand-sensitive content. Do not use real game assets.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#5f9df0` | sky |
| `#6fb03f` | grass |
| `#8c6239` | earth |
| `#ece9e0` | quartz white |
| `#d13a2f` | red blocks |
| `#3c4048` | dark blocks |
| `#ffe14a` | key words |

- **Type:** Bitmap font with a hard shadow, 4 px pixels. Toasts in a dark box with an icon.
- **Light:** One sun from the upper left, hemisphere fill, darker underside of blocks. No bloom.
- **Material:** 16 x 16 textures with pixel noise and nearest-neighbour sampling, rendered at 360 x 640 and doubled.
- **Camera:** First person at eye height with hand bob, third person for the flight.
- **Transition:** Hard cut, like jumping between two saved clips of a game.
- **Sound:** Chip bed at 118 bpm, block clicks, coin for toasts, hurt sound when hearts drop.

## The look (keep these in every scene, not only the first)
- Cubes with ±7% colour noise.
- Hemisphere + one directional light.
- Thick outlined caption.
- Textures are 16 x 16, painted in code with per-pixel noise, drawn nearest-neighbour. Build your own cube mobs and blocks.
- Open in first person (hands, hotbar, hearts) and cut to third person to show the whole scene.
- HUD numbers (counts, hearts) change on the beat of the sound, and a doubling count (1, 2, 4, 8, ...) is an easy, readable gag.

## How it moves
Camera orbits slowly; blocks build or break in waves. Captions are big and outlined.

## How the example tells a story in this look
Idea: Somebody plays a block game and beats it by reaching orbit. Every lesson is a game mechanic.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | First person: meadow, red tower, nearly finished rocket | The hand places the last white blocks, crosshair follows | Hand bob, small turn |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The player steps close, the front wall breaks block by block | Water-blue and lava-orange fill the shafts, the XP number runs to 90 | Step forward |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back | White particle blocks burst, three hearts are lost, the rocket leaves | Looks up, shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Third person in the air, landscape far below | A chain of white blocks marks the path, SIDEWAYS | Flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Night | The empty stage shatters into small cubes, toast STAGE DROPPED / SPEED + | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Block Earth | The capsule circles, toast GOAL REACHED! / ORBIT, speed at the left | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js; Blender (cubes, no textures from games).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Never use assets or skins from a commercial game.
- Keep poly count low.
- The reference repo (claude-shorts-skills) is a look reference only. No game textures, skins or code are copied here.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

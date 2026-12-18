---
name: reel-skills-stickman
description: Stickman look for vertical (9:16) video. 2.5D stickman: a real perspective ground and painted backdrops that parallax, ink-drawn stick people standing in it as billboards, a camera that moves. Good for: Fast faceless storytelling and humour. Not for: Anything that needs realistic emotion.
---

# Stickman

2.5D stickman: a real perspective ground and painted backdrops that parallax, ink-drawn stick people standing in it as billboards, a camera that moves.

- **Use it when:** Fast faceless storytelling and humour.
- **Skip it when:** Anything that needs realistic emotion.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#63bdf2` | sky |
| `#8fce6b` | grass |
| `#ecd3a0` | path |
| `#e5483a` | rocket and key arrows |
| `#ffc83a` | helmet |
| `#10163c` | space |

- **Type:** Segoe Print, 45 px captions with a dark outline. Bubbles are hand-drawn ovals with a tail.
- **Light:** Flat daylight. Each figure has an oval shadow on the ground so it stands in the scene.
- **Material:** Black ink line of 9 px on paper-white heads; sets are painted flats with a thin dark edge.
- **Camera:** Perspective camera at eye height: dolly in during talk, tilt up at lift-off, whip pan between beats.
- **Transition:** Whip pan, 0.4 s.
- **Sound:** Lo-fi bed at 108 bpm, boings on reactions.

## The look (keep these in every scene, not only the first)
- People are drawn on a canvas (thick round-capped limbs, one big head, a face made of 3 to 5 strokes) and placed in a 3D scene as upright billboards, so the camera can move past them.
- The ground is a real plane in perspective with a path; sky, clouds, mountains and hills sit at different depths and shift at different speeds.
- Speech bubbles are hand-drawn ovals with a tail pointing at the speaker, drawn last on top.
- Black ink on a bright, simple world. The characters stay simple; the set carries the detail.

## How it moves
The camera dollies slowly during dialogue and whip-pans on the big beat. People are redrawn with a wobbling ink line at 8 to 12 fps while the camera and the rest of the world run at the full frame rate. Reaction beats are exaggerated: eyes widen, brows jump, mouth opens.

## How the example tells a story in this look
Idea: Two friends watch a launch. One asks, the other explains, and both end up standing on the planet they were talking about.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Path leading to the rocket, hills and mountains in four depths, two people at the sides | The left one points and asks to orbit?, the helmet one turns around | Slow dolly toward the rocket |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, open rocket on a red circle, people small at its feet | They watch the tanks fill, 90% is written in the sky | Push in from 24 to 16 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Back behind the people | gas down! - both throw their arms up, round clouds roll at them, hats shake | Camera recoils, then tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same field, rocket high up | The helmet one points along the sky: sideways! | Pan follows the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Space, the rocket is large on a diagonal | A small astronaut waves at the falling tank: bye, tank! | Slow orbit of 10 degrees |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Small Earth with both people standing on top | They turn their heads after the capsule that passes over them | Slow pull back |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (planes + canvas textures); Canvas 2D for the ink line and faces; HyperFrames for captions.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Side-on flat stickman is the 2D version. If the brief says 2.5D do not flatten the world.
- Keep camera tilt under about 12 degrees or billboards start to look like cardboard.
- Check bubble overlap and the tail draw order in stills before rendering.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

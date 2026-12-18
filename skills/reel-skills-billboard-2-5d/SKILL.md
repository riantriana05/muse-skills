---
name: reel-skills-billboard-2-5d
description: 2.5D billboards look for vertical (9:16) video. Flat 2D sprites standing in a real 3D world; the camera moves and layers slide at different speeds. Good for: Animated 2D characters in a world with depth. Cheap but rich. Not for: Camera moves that look behind the sprites.
---

# 2.5D billboards

Flat 2D sprites standing in a real 3D world; the camera moves and layers slide at different speeds.

- **Use it when:** Animated 2D characters in a world with depth. Cheap but rich.
- **Skip it when:** Camera moves that look behind the sprites.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#8fd3ea` | sky |
| `#f9dcb8` | horizon |
| `#3f9b6b` | pines |
| `#f7b733` | flowers, flame |
| `#f2684a` | rocket and signs |
| `#fbd3a6` | clouds at dusk |
| `#22335e` | night |

- **Type:** Trebuchet MS bold, 52 px. Place names are painted on wooden signs.
- **Light:** Sun behind the boards: long shadows fall toward the viewer on the lawn grid.
- **Material:** Alpha-cut painted planes with a slightly darker edge; lawn with a chalk grid for scale.
- **Camera:** Trucks right by 3 to 6 units per beat, never rotates, so the layers separate.
- **Transition:** Slide, 0.4 s.
- **Sound:** Lo-fi bed at 100 bpm, wooden pops for boards.

## The look (keep these in every scene, not only the first)
- Four or more depth layers.
- Sprites use alpha textures.
- A grid or ground plane for scale.

## How it moves
Sprites are planes facing the camera. Slide the camera 3 to 6 units sideways: the near layers move more than the far ones.

## How the example tells a story in this look
Idea: A stage set outdoors. Everything is a painted board on a stick, and the sun proves it.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Flowers in front, sign ORBIT?, two spectators, rocket, pines, clouds: six depths | Boards sway a little, a spectator lifts an arm | Truck right 3 units |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, the rocket board has a window with two tanks | Levels rise, the sign reads 90% | Truck and push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same meadow | Cloud boards pop up on sticks, the sign flips to UP!, the rocket board lifts | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sky with balloons, birds and clouds | Round boards mark the path | Truck right 6 units |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Dusk above the clouds, large moon | Two boards drift apart at different depths | Truck right |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Star boards, Earth as a disc with a dotted ring | The rocket passes in front of and behind the disc | Truck right 2 units |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js or React Three Fiber; HyperFrames.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Never rotate the camera more than about 15 degrees or the planes reveal themselves.
- Keep sprite resolution at 2x.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

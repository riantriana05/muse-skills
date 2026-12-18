---
name: reel-skills-roblox-blocky
description: Roblox-style 3D look for vertical (9:16) video. Soft rounded blocky avatars with dot faces on smooth plastic parts, neon trim, one strong light and bloom. Good for: Story shorts and "this happened in game" skits told with captions. Not for: Realistic subjects, long dialogue.
---

# Roblox-style 3D

Soft rounded blocky avatars with dot faces on smooth plastic parts, neon trim, one strong light and bloom.

- **Use it when:** Story shorts and "this happened in game" skits told with captions.
- **Skip it when:** Realistic subjects, long dialogue.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#5d6bff` | sky and buildings |
| `#ff6fb0` | neon pink |
| `#27d8ff` | neon cyan |
| `#ff3347` | rocket red |
| `#ff9a1f` | orange shirt and fuel |
| `#f3f4f8` | plastic |
| `#ffd21f` | captions |

- **Type:** One word at a time, Arial Black 92 px in yellow or white with a thick black outline.
- **Light:** Strong warm key, blue-violet fill, neon strips as rim lights. Bright areas bloom with a screen blend at about 45%.
- **Material:** Smooth plastic with rounded edges and a soft highlight. Faces are stickers: two dots and one mouth shape.
- **Camera:** One fixed angle per beat with a 1 unit push, 38 degree lens at avatar height.
- **Transition:** Cut on the beat.
- **Sound:** Pulse bed at 126 bpm, boings, pops, one boom.

## The look (keep these in every scene, not only the first)
- Torso, head, arms and legs are rounded boxes with a small bevel. Faces are two dots and a line or a shock mouth, drawn on the head.
- Plastic is smooth and slightly shiny. One warm key light, cool fill, and neon strips (red, cyan, magenta) for accents.
- Fake bloom: a blurred, brightened copy of the frame composited with screen blend at 40 to 55%.
- Captions are big, yellow, outlined in black, one word at a time.
- Build your own avatars and set. Do not use Roblox logos, avatars or assets.

## How it moves
Hard cuts between 3 to 5 fixed shots, each with a slow push or a drift. Avatars move in stiff, readable poses: a knock is three beats, a shock is brows up and arms out. Captions appear word by word.

## How the example tells a story in this look
Idea: Two block friends launch a rocket and end up riding it. Comedy first, physics in the props.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Both avatars from behind at the pad, tower left, pink and blue blocks behind | They look up, one scratches its head: ORBIT? | Slow push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The orange one leans on the open rocket | It cheers as the tanks fill, neon sign 90% | Push toward the tanks |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Wide low angle | Smoke knocks one over, the other stares into the lens with huge eyes | Shake, then tilt up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Both sit on the flying rocket | Arms up, hair flattened, sign SIDEWAYS | Camera flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Space | The purple one is still on the dropped stage and waves: BYE! | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Glossy Earth, cyan ring | The orange one sits on the upper stage and looks down, speed sign above | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js (rounded boxes); canvas bloom pass; HyperFrames for word captions.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Bloom and exposure blow out fast. Lower the exposure before you raise the bloom.
- Nothing may hide the thing the story is about (a door behind a hill, a screen behind a frame). Check each shot in a still.
- There is no voice here; timing the captions to a fixed script is what keeps it readable.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

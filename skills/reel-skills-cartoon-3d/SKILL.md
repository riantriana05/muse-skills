---
name: reel-skills-cartoon-3d
description: Toon 3D look for vertical (9:16) video. Cel-shaded 3D with a hard terminator, ink outline, rim light and chibi proportions. Good for: Character stories, friendly explainers. Not for: Realism.
---

# Toon 3D

Cel-shaded 3D with a hard terminator, ink outline, rim light and chibi proportions.

- **Use it when:** Character stories, friendly explainers.
- **Skip it when:** Realism.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#3aa7ff` | day sky |
| `#7ed957` | hills |
| `#fff6e8` | hull |
| `#ff5a5f` | red |
| `#ff8a3d` | suit and flame |
| `#4b3f8f` | outline and bands |
| `#ffc83d` | yellow ring |

- **Type:** Arial Rounded / Baloo, 54 px, white with an indigo outline. Comic words as stickers.
- **Light:** Hard key from the upper left, terminator as one clean edge, pale blue rim on the right.
- **Material:** Toon ramp with four steps, inverted-hull outline of 3 px in indigo, no textures.
- **Camera:** Shoulder height of the characters, 36 degree lens, short pushes.
- **Transition:** Iris on the character who speaks next, 0.45 s.
- **Sound:** Pulse bed at 120 bpm, boings and pops, big cartoon boom.

## The look (keep these in every scene, not only the first)
- 3 to 4 shading bands.
- Inverted-hull outline.
- Cool rim light.
- Rounded proportions.

## How it moves
Characters act on short clips (idle, walk, point). Camera uses simple cuts and slow pushes.

## How the example tells a story in this look
Idea: Saturday-morning series, episode one. Captain wants to go to orbit, Bolt does the maths and gets blown over.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pad with both characters in front of the rocket | Captain looks up, a ? pops over its head, Bolt blinks | Push 1 unit |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Burst background, open rocket | Captain points at the tanks while they fill, 90% sticker | Push toward the tanks |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Low angle with smoke balls | FWOOM!, Captain is in the window, Bolt is blown over in the foreground | Shake and tilt |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sky with streaks | wheee!, the rocket leans, smoke balls in a row behind it | Flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet space, yellow moon | POP!, the stage spins away, Captain looks back | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with a highlight | Captain sits on the nose and swings both legs, speed on top | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Blender (EEVEE) or Three.js MeshToonMaterial; HyperFrames assembly.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Outlines break at very small sizes.
- Keep face morphs simple.

## Status
shipped: The author has published real videos in this look, and the rocket story is rendered in this repo.

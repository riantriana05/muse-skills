---
name: reel-skills-ps2-y2k
description: PS2 / Y2K chrome look for vertical (9:16) video. Liquid chrome, acid green, silver sparkles, a fake OS window and a bitmap title. Good for: Early-web nostalgia, tech and gadget topics. Not for: Anything serious or minimal.
---

# PS2 / Y2K chrome

Liquid chrome, acid green, silver sparkles, a fake OS window and a bitmap title.

- **Use it when:** Early-web nostalgia, tech and gadget topics.
- **Skip it when:** Anything serious or minimal.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#b8ff1f` | acid green |
| `#ff3fa4` | hot pink |
| `#2a6bff` | royal blue |
| `#f9fdff` | chrome light |
| `#0c1420` | chrome black band |
| `#9fc3e8` | chrome sky |

- **Type:** Bitmap captions in dark boxes; window text in Verdana with a gradient title bar.
- **Light:** A studio sky reflected in chrome: light sky, hard black horizon band, pale floor. The band slides while the rocket moves.
- **Material:** Liquid chrome as a six-stop gradient with a black band. Smoke is a chrome metaball puddle. White line grid floor, orbit rings as thin glass bands.
- **Camera:** Locked; the floor grid scrolls.
- **Transition:** Cut, windows open without animation.
- **Sound:** Pulse bed at 138 bpm, interface clicks, sparkle on glints.

## The look (keep these in every scene, not only the first)
- Chrome = a 6-stop linear gradient with a black band.
- Acid green and hot pink accents.
- Grid floor in white lines on pale blue.

## How it moves
Chrome gradients scroll slowly over the object. Sparkles twinkle in a loop. Windows pop in with a hard cut.

## How the example tells a story in this look
Idea: A launch operated from a year 2000 desktop. Every step is a dialog box, and the rocket obeys.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pale blue sky, chrome rocket on the grid | WELCOME asks Destination? and orbit is typed | Grid scrolls slowly |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Lilac sky, open rocket with pink and blue tanks | LOADING... runs to 90%, PROPERTIES lists oxygen, fuel and all the rest | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Pink sky | GAS.EXE shows down, ROCKET.EXE shows up, a chrome wave spreads over the floor | Locked, shake 5 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Mint sky | The slider in ROTATE is dragged from up to sideways and the rocket turns with it, leaving chrome echoes | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Blue sky | CONFIRM asks Delete stage_1?, after the click it reads DELETED, you are lighter now | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night blue grid, chrome Earth with green continents | ORBIT.SCR shows the speed, the capsule rides a green ring | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); bitmap type (kit/pixel-font.js); FFmpeg. Other ways that work: HyperFrames; Canvas gradients, or Three.js with an environment map.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Do not smooth the OS window pixels.
- Keep sparkles small and few.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

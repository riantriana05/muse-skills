---
name: reel-skills-aurora-glass
description: Aurora & glass look for vertical (9:16) video. Huge blurred colour fields with frosted cards that blur what is behind them. Good for: Premium, calm tech and AI content. Not for: Busy information.
---

# Aurora & glass

Huge blurred colour fields with frosted cards that blur what is behind them.

- **Use it when:** Premium, calm tech and AI content.
- **Skip it when:** Busy information.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#1b1446` | night |
| `#ff8fb1` | rose |
| `#7a5cff` | violet |
| `#37c8ff` | cyan |
| `#ffb35c` | amber |
| `#36f0b4` | green for orbit |
| `#ffffff` | glass edge |

- **Type:** Segoe UI Variable Light, one word per scene up to 92 px; captions 46 px without highlight colour.
- **Light:** Four colour fields move behind the glass, 1 cycle in 20 s. Glass takes their colour and adds a bright upper edge.
- **Material:** Frosted glass: 14% white, 26 px blur of the background, 1.6 px hairline. Rocket in pearl grey.
- **Camera:** Locked, objects drift by 10 to 20 px.
- **Transition:** Cross-fade of colour fields, 0.9 s.
- **Sound:** Lo-fi bed at 70 bpm, soft chimes, the boom is kept low.

## The look (keep these in every scene, not only the first)
- Cards: 14% white fill, blur 26 px, 1.6 px bright hairline.
- Three to four colour blobs.
- Large, short sentences.

## How it moves
Colour blobs drift slowly. Cards fade and rise 20 px. Never fast.

## How the example tells a story in this look
Idea: A calm wallpaper that explains a launch. Nothing hurries, glass shows what matters.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rose and cyan fields, rocket behind a wide glass card | The word orbit? appears in the card | Drift |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Amber and blue fields, two glass tubes | Cyan and amber liquids rise, small capsule rocket beside them shows the 10% | Drift |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Coral field | A glass bar on the floor bends, chips up and down part | Drift up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Cyan field | A capsule forms round the rocket and leans until it lies, sideways | Drift right |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet and green fields | The capsule narrows in the middle and divides, the lower one loses its colour | Drift apart |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Green and violet fields, glass Earth | The small capsule runs on a hairline ring, 7.8 above, km/s below | Drift |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; CSS backdrop-filter, or Canvas blur.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Backdrop blur is expensive. Pre-blur if rendering is slow.
- Keep contrast above 4.5:1.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

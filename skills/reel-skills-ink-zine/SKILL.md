---
name: reel-skills-ink-zine
description: Ink zine (riso) look for vertical (9:16) video. Three inks printed one after another on cream paper, slightly off register. Good for: Indie, editorial, culture and opinion pieces. Not for: Anything that needs precise colour.
---

# Ink zine (riso)

Three inks printed one after another on cream paper, slightly off register.

- **Use it when:** Indie, editorial, culture and opinion pieces.
- **Skip it when:** Anything that needs precise colour.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#ffd400` | ink one |
| `#ff3f8e` | ink two |
| `#1f5fd8` | ink three |
| `#f5efdf` | uncoated paper |

- **Type:** Impact page titles in blue, 78 px, top left. Courier bold for captions and the page footer.
- **Light:** None. Tone is made by dot size only: yellow at 15 degrees, pink at 45, blue at 75.
- **Material:** Multiply blending, so blue over yellow prints dark green and pink over yellow prints orange. Dots are 6 to 9 px, each ink is shifted 3 to 5 px and jitters 1 px at 8 fps.
- **Camera:** Locked page with a 40 px margin and registration crosses in the corners.
- **Transition:** Hard page change. The new page prints yellow first, pink after 0.15 s, blue after 0.3 s.
- **Sound:** Lo-fi bed at 98 bpm, one mechanical snap per ink pass.

## The look (keep these in every scene, not only the first)
- Exactly three inks (yellow, pink, blue here) with multiply blending.
- Halftone dots at different angles per ink.
- Cream paper with grain.
- Monospace caption.

## How it moves
Each ink layer is offset by a few pixels and jitters 1 to 2 px at 8 fps. Layers "print" in one after another.

## How the example tells a story in this look
Idea: A six-page fan zine run off at night on a three-colour copier. The story advances one printed page per beat, and the misprint is part of the charm.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Title HOW?, truss tower left, rocket over a huge yellow sun disc, pink question mark right | The three inks arrive one after another and the rocket becomes complete | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Title FULL TANKS, open rocket left, 90% in pink, ten dotted squares in two rows | Squares print in pairs, the tank halftone grows denser as it fills | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Title KA-BOOM, yellow rays from the nozzle, smoke rings in all three inks | DOWN stamps left in pink, UP stamps right in blue and climbs with the rocket | Locked with a 3 px misprint shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Title LEAN IN, curved horizon of three overlapping dot fields | Rocket arcs over on a dotted pink path, a pink arrow lengthens to the right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Title DROP IT on a full blue dot field | The lower half slides away in blue, the upper half keeps all three inks and its flame | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Title IN ORBIT with the speed beside it, yellow Earth knocked out of the blue field | The rocket travels on a dotted pink ring, the speed counts to 7.8 | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas halftone, multiply blend.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Registration error is the style. Keep it, but under 8 px.
- Light text on halftone needs a solid backing.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

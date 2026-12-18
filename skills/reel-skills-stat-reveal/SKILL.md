---
name: reel-skills-stat-reveal
description: Stat reveal look for vertical (9:16) video. One giant number with a unit, backed by a crowd of icons that makes the scale physical. Good for: A single shocking figure. Not for: Two or more competing numbers.
---

# Stat reveal

One giant number with a unit, backed by a crowd of icons that makes the scale physical.

- **Use it when:** A single shocking figure.
- **Skip it when:** Two or more competing numbers.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f4d03f` | field |
| `#1a1a1a` | number and crowd |
| `#e8402a` | fuel, flame, emphasis |
| `#1f6feb` | oxygen and sea |
| `#fffaf0` | the hero and land |

- **Type:** Impact number, 260 to 340 px, plain sentence in Segoe UI bold below it.
- **Light:** Flat poster colour, no light and no shadow.
- **Material:** Flat silkscreen colour. Crowd is solid black, only the hero has an outline and colour.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Posters rise, 0.3 s.
- **Sound:** Epic drums at 110 bpm, boom when the number lands.

## The look (keep these in every scene, not only the first)
- Number is at least 30% of the frame width.
- A plain-words comparison under the number.
- Icons are simple and all the same shape.

## How it moves
The number counts up with an ease-out and lands on a tiny overshoot. Icons fill rows left to right; the highlighted ones pop.

## How the example tells a story in this look
Idea: A billboard that does arithmetic with rockets. A hundred tiny copies obey the number above them.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | 200 km across the full width, hero on a line | Tiny rockets hop left and right of it | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | 90% over five rows of twenty | Rockets colour in one by one, red fuel and blue oxygen, ten stay black | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | UP over three rows of ten | Each rocket lights at its own moment and leaves, red arrows push down along the bottom | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Degrees counter to 62 | The crowd leans over in a wave from left to right | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | 2 becomes 1 | Every lower stage drops at once and tumbles, the upper halves climb | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | 7.8 over a blue globe | Twenty-four stages chase each other around the Earth, the hero leads | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames (HTML + GSAP).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- The comparison must be checked and sourced.
- Do not let the counting animation run longer than the sentence that introduces it.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

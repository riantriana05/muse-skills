---
name: reel-skills-bar-race
description: Bar chart race look for vertical (9:16) video. Bars overtake each other step by step while the year ticks as a huge ghost number. Good for: Rankings over time: brands, countries, launches per agency. Not for: Fewer than 3 entities or fewer than 6 time steps.
---

# Bar chart race

Bars overtake each other step by step while the year ticks as a huge ghost number.

- **Use it when:** Rankings over time: brands, countries, launches per agency.
- **Skip it when:** Fewer than 3 entities or fewer than 6 time steps.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f6f3ec` | paper |
| `#1c1b22` | ink and caption plate |
| `#ff8a2a` | fuel |
| `#38b6e8` | oxygen |
| `#7a5cff` | height |
| `#19b37b` | speed |
| `#e24a5a` | weight |

- **Type:** Arial Black for the mission clock (190 px at 13% opacity) and strip labels, Bahnschrift bold for bar labels and values.
- **Light:** None, flat print colour.
- **Material:** Bars are solid colour with a 12 px rounded end, each with one white pictogram.
- **Camera:** Fixed view with a slow 2 % push per beat. The strip on top works like a live feed.
- **Transition:** Hard cut. The race never stops, so a transition would break it.
- **Sound:** Pulse bass at 124 bpm, tick on key words, thud and white flash at staging.

## The look (keep these in every scene, not only the first)
- Maximum 6 bars on a phone.
- Colour by entity, never by rank.
- The value label rides the bar end.
- Year as a 25% opacity ghost number, bottom right.

## How it moves
Interpolate value and rank between keyframes with a cubic ease. Bars reorder with a vertical spring. The year steps forward on a fixed cadence of 0.5 to 0.8 s.

## How the example tells a story in this look
Idea: Fuel, oxygen, weight, height and speed race toward 100%. Who leads tells you which part of the flight you are in.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Strip: rocket on a green start line, START left, ORBIT right. Five bars below | Fuel, oxygen and weight spring to 100%, height and speed sit at 0% | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Strip: rocket lying on its side, tanks open. Two big bars replace the race | Striped orange and blue bar grows to 90%, a black bar labelled the rocket itself stays at 10% | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Strip: pad with smoke, arrows down and up | Race clock starts at 0:00, fuel and oxygen begin to shrink | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Strip: dashed arc across a darkening sky | Height and speed climb, weight drops to second place | Slow 2 % push, bars glide past each other |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Strip: night sky, stages apart | Weight bar collapses on the flash, fuel bar refills because the full second stage takes over | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Strip: curved Earth with dashed orbit | Height and speed finish at 100% together, the speed bar gets a black outline and a 7.8 km/s badge | Slow 2 % push, hold at 9:00 |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames (HTML + GSAP); plain JS interpolation (D3 optional).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Do not re-sort every frame. Interpolate rank, do not sort per frame, or bars jitter.
- More than about 12 steps in 15 s is unreadable.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

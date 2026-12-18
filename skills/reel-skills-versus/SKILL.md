---
name: reel-skills-versus
description: Versus look for vertical (9:16) video. Two sides, two colours, one metric at a time. Good for: A against B comparisons with 3 metrics. Not for: Comparing more than two things.
---

# Versus

Two sides, two colours, one metric at a time.

- **Use it when:** A against B comparisons with 3 metrics.
- **Skip it when:** Comparing more than two things.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#ff5a36` | left corner |
| `#d93f1d` | left shade |
| `#2451e6` | right corner |
| `#1a3bb4` | right shade |
| `#111111` | divider and caption plates |
| `#ffd23f` | key words |

- **Type:** Arial Black capitals, headings scaled to fit each half, caption on black plates per line.
- **Light:** Flat colour on both halves and no shadow, so the two sides stay equal.
- **Material:** Full-bleed flat colour fields cut by a 12 px black diagonal.
- **Camera:** Fixed view with a slow 2 % push per beat. Halves slam in from both sides in 0.35 s.
- **Transition:** Whip pan, 0.34 s.
- **Sound:** Epic drums at 118 bpm, a go hit when the winner is clear.

## The look (keep these in every scene, not only the first)
- Left and right are full-bleed colour fields.
- Subjects face each other.
- Three metrics maximum.

## How it moves
The split slides in. Metric bars fill alternately. The winner of each row flashes once.

## How the example tells a story in this look
Idea: A title fight. Every idea in the story is split into two corners of the ring.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | UP against ORBIT | Left a toy rocket hops and falls back, right the hero waits on its pad | Slow 2 % push after the slam |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | ROCKET against FUEL + OXYGEN | Left only an outline and a 10% meter, right two tanks fill and the meter reaches 90% | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | GAS equals ROCKET, badge shows an equals sign | Fat arrow down on the left through yellow puffs, fat arrow up on the right | Shake on ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | HEIGHT against SIDEWAYS | Left arrow creeps up, right arrow shoots right while the rocket leans over a dotted arc | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | EMPTY TANK against UPPER STAGE | Left stage goes dark and sinks, right stage lights and its meter fills | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | TOO SLOW against 7.8 KM/S | Left path falls back to the ground again and again, right path closes into a circle | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames (HTML + GSAP).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Use fair, sourced numbers. A versus video is a claim.
- Do not declare one overall winner unless the data does.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-timeline-rail
description: Timeline rail look for vertical (9:16) video. A vertical rail where the current event glows and the others dim. Good for: Step-by-step sequences: countdowns, histories, checklists. Not for: Events with no clear order.
---

# Timeline rail

A vertical rail where the current event glows and the others dim.

- **Use it when:** Step-by-step sequences: countdowns, histories, checklists.
- **Skip it when:** Events with no clear order.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#14110f` | page |
| `#211c18` | cards |
| `#f3e9dc` | ink |
| `#ff9d3d` | current station |
| `#8c7f70` | past and future |
| `#7cc8ff` | oxygen and window |

- **Type:** Consolas for clock times, Georgia for names, numbers and caption.
- **Light:** A soft halo around the current dot, nothing else.
- **Material:** Matte dark paper, 2 px card borders.
- **Camera:** The rail scrolls up one stop per beat, 0.6 s ease. A 2 % push runs under every beat.
- **Transition:** No cut: the scroll is the transition.
- **Sound:** Lo-fi at 84 bpm, tick per key word, soft snap per stop.

## The look (keep these in every scene, not only the first)
- Left rail, right-aligned time stamps in a monospace face.
- Current step is bigger and brighter.
- Maximum 6 visible steps.

## How it moves
The rail scrolls up one step per beat. The current dot pulses once on arrival. Past steps dim to 40%.

## How the example tells a story in this look
Idea: The launch as a railway line with six stations and a mission clock.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Station T-0:10, card with rocket and tower | Vapour drifts off the hull, five stations wait below | Scrolls in |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Station T-0:05, card cropped tight on the tanks | Levels rise, a 92 px number counts to 90% | Scrolls one stop |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Station T+0:00, card with pad | Smoke spreads along the card floor, orange arrow down, white arrow up | Scrolls one stop |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Station T+1:00, card with altitude rings | Rocket leans over along a dotted arc | Scrolls one stop |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Station T+3:47, rocket on a diagonal | Stages part, numerals 1 and 2 mark them | Scrolls one stop |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Station T+9:00, sepia Earth with orbit | Counter lands on 7.8, the rail ends here | Holds |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames (HTML + GSAP).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Keep step text under 5 words.
- Do not scroll continuously. Step it.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

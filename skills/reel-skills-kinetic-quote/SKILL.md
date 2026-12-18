---
name: reel-skills-kinetic-quote
description: Kinetic quote look for vertical (9:16) video. A short quote set huge, one word in colour, a lower third with name and role. Good for: A strong sentence, an opening line, a real quotation with a source. Not for: Long text.
---

# Kinetic quote

A short quote set huge, one word in colour, a lower third with name and role.

- **Use it when:** A strong sentence, an opening line, a real quotation with a source.
- **Skip it when:** Long text.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#12304a` | navy |
| `#b8321f` | brick red |
| `#f6ecd6` | cream |
| `#ffc629` | key word |

- **Type:** Impact, every line fitted to its own width, 90 to 260 px.
- **Light:** Flat colour, no light source. The yellow key word is the brightest thing on screen.
- **Material:** Flat colour, type only, plus one 60 px rocket as punctuation.
- **Camera:** Fixed view with a slow 2 % push per beat.
- **Transition:** Whip, 0.28 s.
- **Sound:** Pulse bed at 112 bpm, a snap per line, a heavy thud for DOWN.

## The look (keep these in every scene, not only the first)
- Condensed heavy face, 96 px+.
- One accent colour on one word.
- Name card in cream with a dark accent bar.

## How it moves
Words land at their timestamp; the key word flashes to the accent colour; the lower third slides in.

## How the example tells a story in this look
Idea: Words as actors. 90% fills up, DOWN falls, SIDEWAYS tips over, DROP IT drops, and the last sentence runs round the Earth.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Navy: HOW DOES / A ROCKET / REACH / ORBIT? | Lines land with the voice, ORBIT? in yellow, small rocket beside REACH | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Navy: ABOUT / 90% / OF ITS WEIGHT IS / FUEL AND OXYGEN. | The number fills with yellow from its base and stops at nine tenths of its height | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red: GAS BLASTS / DOWN, / SO THE ROCKET / GOES UP. | DOWN falls from the top and squashes, the rocket leaves beside it | 8 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Navy: THEN IT / TIPS OVER, / TO RACE / SIDEWAYS. | TIPS OVER tilts, SIDEWAYS races in from the left | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Red: TANK EMPTY? / DROP IT. / LIGHTER IS FASTER. | DROP IT falls out of the frame, the italic line shoots in | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark navy with the Earth | AT 7.8 KM/S stands on top, the rest of the sentence runs round the planet | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; word timestamps.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Do not invent quotations or people. Set your own script, or quote a real source and name it.
- Two effects on one line cancel each other. Only the key word acts.
- Check the reading order with the sound off: size pulls the eye before position does.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

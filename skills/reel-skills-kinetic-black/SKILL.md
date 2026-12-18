---
name: reel-skills-kinetic-black
description: Kinetic type on black look for vertical (9:16) video. Black canvas, huge type that lands word by word with the voice, one word in the accent colour. Good for: Talking-head-free explainers and hooks. The cheapest style that still feels edited. Not for: Anything that needs a picture to make sense.
---

# Kinetic type on black

Black canvas, huge type that lands word by word with the voice, one word in the accent colour.

- **Use it when:** Talking-head-free explainers and hooks. The cheapest style that still feels edited.
- **Skip it when:** Anything that needs a picture to make sense.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#000000` | page |
| `#ffffff` | letters |
| `#ff4b2b` | everything that burns, drops or matters |
| `#6b6b70` | secondary |

- **Type:** Impact only, 46 to 330 px, letters stretched 1.35x wide in the stack so the column reads as a hull.
- **Light:** No light at all. White and orange type on pure black; contrast does the work of light.
- **Material:** Pure type and three triangles for nose and fins.
- **Camera:** Fixed view with a slow 2 % push per beat. Scale and position of the words create the depth.
- **Transition:** Hard cuts on the beat.
- **Sound:** Epic drums at 96 bpm, thud on every key word, boom on cuts.

## The look (keep these in every scene, not only the first)
- Pure black, two greys, one accent.
- Heavy condensed or grotesque face, 90 to 200 px.
- Maximum two lines of emphasis on screen at once.
- Keep text inside the safe area (top 14% and bottom 20% stay clear).

## How it moves
Each word enters at its timestamp (scale 0.9 → 1, opacity 0 → 1 in 4 to 6 frames). Earlier lines fade to 30%. A thin progress line runs along the bottom.

## How the example tells a story in this look
Idea: The word does what it means. ROCKET is a rocket, DOWN slams down, DROP loses its letters, EARTH gets an orbit made of the word falling.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Letter stack centre, black everywhere | Stack stands, a 360 px question mark slams in at the word orbit | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Stack left, 330 px number right | The lower letters fill with orange and grey from the bottom while the number counts to 90 | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | DOWN in 250 px across the frame | DOWN falls from above and squashes, the letters G A S pour from the stack, UP rises on both sides | Shake for half a second |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Stack on an arc from lower left to upper right | The whole word leans over 69 degrees, SIDEWAYS slides in with three ghost copies | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Stack centre, DROP tilted at the left | K E T fall and tumble out of frame, GO flickers where the second engine is, LIGHTER lands lower right | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | EARTH in the middle of a thin ring | The word falling repeats around the ring behind a small red triangle, the number lands on 7.8 | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; word timestamps from your TTS or Whisper.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- If words and voice drift, regenerate timestamps. Do not nudge by hand.
- Do not animate every word differently. Pick one entrance and keep it.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

---
name: reel-skills-bauhaus-beat
description: Bauhaus beat look for vertical (9:16) video. Circle, triangle and square in primaries on a strict grid; the beat counter fills with the music. Good for: Music-led edits, design topics, rhythm. Not for: Content that needs detail.
---

# Bauhaus beat

Circle, triangle and square in primaries on a strict grid; the beat counter fills with the music.

- **Use it when:** Music-led edits, design topics, rhythm.
- **Skip it when:** Content that needs detail.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f1e6cf` | cream |
| `#d8291f` | red |
| `#f3b61f` | yellow |
| `#1f4fa3` | blue |
| `#16130f` | black |

- **Type:** Century Gothic, lower case only, captions in a ruled box. One number at 110 px.
- **Light:** Flat ink on paper, no light source.
- **Material:** Flat printed ink with a light paper grain.
- **Camera:** Fixed view with a slow 2 % push per beat. Everything snaps to the grid.
- **Transition:** Cut exactly on the downbeat.
- **Sound:** Pulse bed at 120 bpm is the clock. Eight squares at the bottom fill with the beat, thuds only on one.

## The look (keep these in every scene, not only the first)
- Red, yellow, blue, black on cream.
- Hard 60 px grid.
- Black rules and a small caption.

## How it moves
Shapes snap to grid positions on the beat and rotate in 15-degree steps. Nothing eases on the beat; it lands.

## How the example tells a story in this look
Idea: A stage design by a metronome. Circle, triangle and square play rocket, flame, tank, horizon and Earth.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Yellow circle, rocket of triangle, square and circle, blue ground bar | A new piece lands on every beat until the rocket is complete | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow field with a cream column for the open rocket, 2 x 5 squares | One square per half beat changes colour, nine in total | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Blue circle behind the rocket, black ground bar | Circles roll out left and right, the rocket climbs one grid step per beat | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue field, concentric yellow and red horizon | The rocket turns 15 degrees on each beat until it lies flat, a black arrow lands | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Field cut on the diagonal, red over black | On the beat the halves jump apart by one grid step, then drift | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Cream, Earth as a blue circle with a triangle, a circle and a square as continents | The capsule steps round a black ring | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; beat times from your audio.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Beat detection must come from the actual track.
- Do not add gradients.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

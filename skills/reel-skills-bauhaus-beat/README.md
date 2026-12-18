# Bauhaus beat

Circle, triangle and square in primaries on a strict grid; the beat counter fills with the music.

[![Storyboard of the rocket story in the Bauhaus beat look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/bauhaus-beat.mp4)

**[Watch the 24 second example](../../../showcase/rocket/bauhaus-beat.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · beat times from your audio |
| Cost | free, local |

**Use it when:** Music-led edits, design topics, rhythm.
**Skip it when:** Content that needs detail.

## The idea

A stage design by a metronome. Circle, triangle and square play rocket, flame, tank, horizon and Earth.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Yellow circle, rocket of triangle, square and circle, blue ground bar | A new piece lands on every beat until the rocket is complete | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow field with a cream column for the open rocket, 2 x 5 squares | One square per half beat changes colour, nine in total | Slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Blue circle behind the rocket, black ground bar | Circles roll out left and right, the rocket climbs one grid step per beat | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue field, concentric yellow and red horizon | The rocket turns 15 degrees on each beat until it lies flat, a black arrow lands | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Field cut on the diagonal, red over black | On the beat the halves jump apart by one grid step, then drift | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Cream, Earth as a blue circle with a triangle, a circle and a square as continents | The capsule steps round a black ring | Slow 2 % push |

## The look, as rules

- Red, yellow, blue, black on cream.
- Hard 60 px grid.
- Black rules and a small caption.

## How it moves

Shapes snap to grid positions on the beat and rotate in 15-degree steps. Nothing eases on the beat; it lands.

## Pitfalls

- Beat detection must come from the actual track.
- Do not add gradients.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/bauhaus-beat&play`
- **Render it again:** `node scripts/render-story.mjs bauhaus-beat --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Bauhaus beat* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Bauhaus beat" look from reel-skills.
Read styles/flat-and-sticker/bauhaus-beat/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A stage design by a metronome. Circle, triangle and square play rocket, flame, tank, horizon and Earth. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f1e6cf cream, #d8291f red, #f3b61f yellow, #1f4fa3 blue, #16130f black.
Type: Century Gothic, lower case only, captions in a ruled box. One number at 110 px.
Light: Flat ink on paper, no light source.
Material: Flat printed ink with a light paper grain.
Camera: Fixed view with a slow 2 % push per beat. Everything snaps to the grid.
Transition: Cut exactly on the downbeat.
Sound: Pulse bed at 120 bpm is the clock. Eight squares at the bottom fill with the beat, thuds only on one.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 bauhaus

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

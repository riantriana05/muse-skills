# Brick toy

Everything built from studded bricks and plates, glossy plastic, on a baseplate.

[![Storyboard of the rocket story in the Brick toy look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/lego-brick.mp4)

**[Watch the 24 second example](../../../showcase/rocket/lego-brick.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (instanced boxes + cylinders) · Blender |
| Cost | free, local |

**Use it when:** Playful explainers, build-up stories.
**Skip it when:** Organic subjects.

## The idea

You could build this. Fuel is translucent round plates, staging is the click of two parts coming apart.

## Art direction

| Colour | Use |
|---|---|
| `#f2f1ea` | white bricks |
| `#cf1f22` | red |
| `#1463b8` | sea and Earth |
| `#f6c518` | yellow |
| `#23242a` | black rings |
| `#2f9a44` | land and baseplate |
| `#2e9bff` | clear blue |
| `#ff7a1a` | clear orange |

- **Type:** Arial Black on printed tile shapes; captions white with a dark outline, 48 px.
- **Light:** Warm key from the upper left with a soft shadow, pale sky fill, a small highlight on every stud.
- **Material:** ABS plastic at roughness 0.28 with a thin gap between bricks. Studs on every top face. No brand name on the studs.
- **Camera:** 35 degree lens at toy height, small pushes. A 2 % push runs under every beat.
- **Transition:** Cut, then the new set snaps together.
- **Sound:** Pulse bed at 120 bpm, a click per layer that rises in pitch with height.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Green baseplate, red lattice tower, small truck | The rocket assembles in 20 layers while a STEP counter runs | Slow 2 % push, then a 2 unit push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow room, rocket close up | The front bricks fly off, clear blue and orange rounds stack up inside to nine tenths | Push from 27 to 18 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Baseplate again | Round bricks tumble out as smoke, tags DOWN and UP clip on | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue sea of studs, brick clouds | White single bricks mark the path behind the rocket | Follows to the right |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Night, loose studs as stars | CLICK! - the stages separate at the black plate, bricks rattle | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth built in layers with studs, ring of yellow bricks | The upper stage rides the ring | Slow 2 % push |

## The look, as rules

- Glossy plastic (roughness 0.28).
- Studs on every top.
- Primary colours.
- Baseplate grid.
- Every landing makes a short click plus a soft thud; building bottom-up makes the clicks rise in pitch with height.
- Studs are instanced cylinders. Several hundred bricks stay smooth that way.
- End with a three-beep countdown and a lift-off: the finished toy is the payoff.

## How it moves

Bricks fall in and snap one by one from the bottom up with a tiny bounce; the build-up is the animation.

## Pitfalls

- Use instancing or previews become slow.
- Do not use real brand names or logos.
- A silent build-up feels dead. Put the snap sounds on the same frames as the landings.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/lego-brick&play`
- **Render it again:** `node scripts/render-story.mjs lego-brick --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Brick toy* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Brick toy" look from reel-skills.
Read styles/game-and-retro/lego-brick/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: You could build this. Fuel is translucent round plates, staging is the click of two parts coming apart. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #f2f1ea white bricks, #cf1f22 red, #1463b8 sea and Earth, #f6c518 yellow, #23242a black rings, #2f9a44 land and baseplate, #2e9bff clear blue, #ff7a1a clear orange.
Type: Arial Black on printed tile shapes; captions white with a dark outline, 48 px.
Light: Warm key from the upper left with a soft shadow, pale sky fill, a small highlight on every stud.
Material: ABS plastic at roughness 0.28 with a thin gap between bricks. Studs on every top face. No brand name on the studs.
Camera: 35 degree lens at toy height, small pushes. A 2 % push runs under every beat.
Transition: Cut, then the new set snaps together.
Sound: Pulse bed at 120 bpm, a click per layer that rises in pitch with height.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Also in this look

- [studies/brick-rocket](../../../studies/brick-rocket/): a separate motion study, a toy-brick rocket that builds itself. [Video](../../../studies/videos/brick-rocket.mp4)

## Sources

- its-applied-ai: Lego-style
- its-applied-ai.com/r/styles #40 "Lego Style" (paper plane world)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

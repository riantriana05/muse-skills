# Dot-matrix art

A painting drawn into a grid of round LED dots on black, brightness mapped to dot size.

[![Storyboard of the rocket story in the Dot-matrix art look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/dot-matrix-art.mp4)

**[Watch the 24 second example](../../../showcase/rocket/dot-matrix-art.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Pixel, dot & ASCII |
| Status | **showcase** · **inferred**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. |
| The example runs on | Canvas 2D (kit/story-kit.js) · bitmap type (kit/pixel-font.js) · FFmpeg |
| You could also build it with | Canvas or Python image library · one draw function per frame |
| Cost | free, local |

**Use it when:** Art-forward explainers, LED-board nostalgia.
**Skip it when:** Small text.

## The idea

A painter was given a stadium screen. The sky feels everything the rocket does.

## Art direction

| Colour | Use |
|---|---|
| `#0c1f5c` | night blue |
| `#2f6fd0` | stroke blue |
| `#f2c14e` | star yellow |
| `#8a2f6f` | plum |
| `#c8402f` | fire red |
| `#3fa8d8` | day |
| `#ff9ad0` | pink |
| `#fff6dc` | hull |

- **Type:** Bitmap letters on the dot grid, at least 6 dots tall, on a dark plate.
- **Light:** Dot size is brightness: 1 px for shadow, 3.3 px for full light.
- **Material:** 120 x 213 round lamps at a 6 px pitch on black. The sky is noise stretched along the flow and twisted by two or three whirls.
- **Camera:** Locked wall.
- **Transition:** Blocks of lamps switch over, 0.4 s.
- **Sound:** Lo-fi bed at 92 bpm, chimes, swishes for the wind.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Blue night with a glowing moon and whirls, green field in short strokes | The sky flows round the rocket | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Plum sky, large open rocket | Tanks fill, 90%, OXYGEN and FUEL in their colours | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Red sky | At ignition two whirls form left and right of the flame and pull the strokes down | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Cyan sky | The whirl travels with the rocket and strokes of white and gold stay behind it | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet sky | A burst of strokes at the joint, EMPTY sinks, LIGHTER rises | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark blue, one whirl that fills the frame | The Earth sits in its eye, the capsule draws a ring of strokes | Locked |

## The look, as rules

- Black background.
- Dot size encodes brightness, colour encodes hue.
- 120 × 213 dots for 9:16.

## How it moves

The picture is a function of time. Redraw the whole grid each frame at 30 fps.

## Pitfalls

- Pick a dot pitch that survives phone compression (6 px or more).
- The method is inferred.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=pixel-dot-ascii/dot-matrix-art&play`
- **Render it again:** `node scripts/render-story.mjs dot-matrix-art --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Dot-matrix art* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Dot-matrix art" look from reel-skills.
Read styles/pixel-dot-ascii/dot-matrix-art/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A painter was given a stadium screen. The sky feels everything the rocket does. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0c1f5c night blue, #2f6fd0 stroke blue, #f2c14e star yellow, #8a2f6f plum, #c8402f fire red, #3fa8d8 day, #ff9ad0 pink, #fff6dc hull.
Type: Bitmap letters on the dot grid, at least 6 dots tall, on a dark plate.
Light: Dot size is brightness: 1 px for shadow, 3.3 px for full light.
Material: 120 x 213 round lamps at a 6 px pitch on black. The sky is noise stretched along the flow and twisted by two or three whirls.
Camera: Locked wall.
Transition: Blocks of lamps switch over, 0.4 s.
Sound: Lo-fi bed at 92 bpm, chimes, swishes for the wind.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Reference reel from the author (inferred method)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

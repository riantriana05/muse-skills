# Pixel science 3D

A small 3D render snapped to a 16-colour palette, with one pixel gauge per step and a typed subtitle.

[![Storyboard of the rocket story in the Pixel science 3D look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/pixel-science-3d.mp4)

**[Watch the 24 second example](../../../showcase/rocket/pixel-science-3d.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Pixel, dot & ASCII |
| Status | **showcase** · **inferred**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js small render target + palette quantiser · HUD drawn in the low-res buffer |
| Cost | free, local |

**Use it when:** Science and machines (engines, rockets, circuits) with a gamer feel.
**Skip it when:** Fine detail.

## The idea

A lab film from a 16-colour workstation. One model, one instrument, one fact per step.

## Art direction

| Colour | Use |
|---|---|
| `#1a1c3a` | paper dark |
| `#2b3166` | grid |
| `#f2f5e6` | hull |
| `#d0453c` | red |
| `#f08a3a` | fuel |
| `#4f8fd6` | oxygen |
| `#ffd35a` | values |
| `#9fd46a` | land |

- **Type:** Bitmap font at 4 px per dot for text and 8 to 12 px for values; step header in a frame.
- **Light:** One hard sun with a hard shadow, so dithering has a clear edge to describe.
- **Material:** 16 fixed colours with an ordered dither; model with 20 sides and no textures.
- **Camera:** Turntable at 45 degrees per second, 34 degree lens; a push only for the tanks.
- **Transition:** Blinds in 8 px steps, 0.35 s.
- **Sound:** Chip bed at 100 bpm, quiet ticks for the typed subtitle, coin for values.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | STEP 1/6 THE QUESTION, model on a round plate | The turntable runs, a dotted line leads to ORBIT? | Turntable |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | STEP 2/6 WHAT IS INSIDE, front removed | Two bar gauges and both tanks climb together, 90% OF WEIGHT | Push from 33 to 25 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | STEP 3/6 PUSH | Square particles fall, GAS with an arrow down, ROCKET with an arrow up | Rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | STEP 4/6 TIP OVER, dotted path | A needle instrument TILT follows the model, value in degrees | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | STEP 5/6 LET GO | EMPTY sticks to the falling stage, the SPEED needle moves | Pulls back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | STEP 6/6 KEEP FALLING, Earth with a yellow ring | The upper stage circles, 7.8 KM/S | Locked |

## The look, as rules

- Render at 180 x 320 and scale by exactly 4, so every pixel is square.
- Palette quantise with an ordered dither, using one hard light.
- HUD and text sit on the same pixel grid.
- One instrument per step, and it shows a value the picture also shows.

## How it moves

The model turns slowly; gauges tick; particles are single pixels; the subtitle types.

## Pitfalls

- The method is inferred from reference reels. Test it on your own scene.
- Integer scale only.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=pixel-dot-ascii/pixel-science-3d&play`
- **Render it again:** `node scripts/render-story.mjs pixel-science-3d --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Pixel science 3D* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Pixel science 3D" look from reel-skills.
Read styles/pixel-dot-ascii/pixel-science-3d/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A lab film from a 16-colour workstation. One model, one instrument, one fact per step. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #1a1c3a paper dark, #2b3166 grid, #f2f5e6 hull, #d0453c red, #f08a3a fuel, #4f8fd6 oxygen, #ffd35a values, #9fd46a land.
Type: Bitmap font at 4 px per dot for text and 8 to 12 px for values; step header in a frame.
Light: One hard sun with a hard shadow, so dithering has a clear edge to describe.
Material: 16 fixed colours with an ordered dither; model with 20 sides and no textures.
Camera: Turntable at 45 degrees per second, 34 degree lens; a push only for the tanks.
Transition: Blinds in 8 px steps, 0.35 s.
Sound: Chip bed at 100 bpm, quiet ticks for the typed subtitle, coin for values.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Reference reels from the author (inferred method)
- pixelfx

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

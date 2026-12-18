# Cyber HUD

Neon wireframe subject, target-lock brackets, radar sweep, one large readout, a faint grid.

[![Storyboard of the rocket story in the Cyber HUD look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/cyber-hud.mp4)

**[Watch the 24 second example](../../../showcase/rocket/cyber-hud.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas or SVG |
| Cost | free, local |

**Use it when:** Security, AI, defence-flavoured tech topics.
**Skip it when:** Warm human stories.

## The idea

The system was told to find orbit. It scans, locks, tracks and reports, and it uses red only for what matters now.

## Art direction

| Colour | Use |
|---|---|
| `#03080c` | background |
| `#34f0ff` | wireframe and frames |
| `#ff2f4b` | alarm red, once per beat |
| `#ffb13b` | fuel and flame |
| `#a9dbe2` | small text |

- **Type:** Cascadia Mono in capitals: 30 px tags, 66 px readout, 40 px captions on a dark strip.
- **Light:** Only the lines emit light; bloom of 12 px. Hidden lines are drawn at 20%.
- **Material:** Hull as 13 rings and 12 ribs from a true 3D projection, scanlines at 18%.
- **Camera:** The model turns at 40 degrees per second, the frame is fixed.
- **Transition:** Cut with a re-lock: brackets fly in and settle in 0.28 s.
- **Sound:** Synth bed at 112 bpm, blips for scans, a snap for each lock.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty grid, radar at the upper right | A scan line rises and draws the wireframe, brackets lock ROCKET, the radar finds ORBIT ? | Model turns |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Larger body, lock on the lower half in red | Amber and cyan rings stack up in the tanks, readout 90% OF WEIGHT | Slow turn |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Body over a ground line | Amber sparks fall, GAS in red down, ROCKET in cyan up | Body rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Body in the centre of an artificial horizon | The horizon ladder rolls, a red needle runs along the arc, readout in degrees | Horizon turns with the body |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Body on a diagonal | The lower part turns red and is tagged EMPTY, the upper part LIGHTER | Two locks drift apart |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wire Earth with coast lines | Path drawn round it, at full speed it turns red and locks ORBIT | Earth turns |

## The look, as rules

- Cyan on near-black with one alarm red, used once per beat.
- At most four instruments on screen: body, lock, readout, radar. Cut everything that only decorates.
- Monospace labels in uppercase, nothing under 26 px.
- Hidden lines at 20% so the body keeps its volume.
- Scanlines at 18%.

## How it moves

The scan line draws the body, brackets snap in and settle, the radar sweeps and dots fade behind it. The readout changes only when the picture does.

## Pitfalls

- HUD clutter kills readability. Use at most 4 elements.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/cyber-hud&play`
- **Render it again:** `node scripts/render-story.mjs cyber-hud --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Cyber HUD* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Cyber HUD" look from reel-skills.
Read styles/ui-type-abstract/cyber-hud/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The system was told to find orbit. It scans, locks, tracks and reports, and it uses red only for what matters now. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #03080c background, #34f0ff wireframe and frames, #ff2f4b alarm red, once per beat, #ffb13b fuel and flame, #a9dbe2 small text.
Type: Cascadia Mono in capitals: 30 px tags, 66 px readout, 40 px captions on a dark strip.
Light: Only the lines emit light; bloom of 12 px. Hidden lines are drawn at 20%.
Material: Hull as 13 rings and 12 ribs from a true 3D projection, scanlines at 18%.
Camera: The model turns at 40 degrees per second, the frame is fixed.
Transition: Cut with a re-lock: brackets fly in and settle in 0.28 s.
Sound: Synth bed at 112 bpm, blips for scans, a snap for each lock.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 cyber

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

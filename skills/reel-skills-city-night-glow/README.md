# City night glow

Dark towers with lit windows, a halo bloom, one bright trail climbing into the sky.

[![Storyboard of the rocket story in the City night glow look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/city-night-glow.mp4)

**[Watch the 24 second example](../../../showcase/rocket/city-night-glow.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js or Blender · bloom as a blurred additive pass |
| Cost | free, local |

**Use it when:** Cities, tech, nightlife, urban stories.
**Skip it when:** Anything needing daylight clarity.

## The idea

A single photograph with the shutter left open. Light is the only actor.

## Art direction

| Colour | Use |
|---|---|
| `#03050f` | night |
| `#1b2244` | towers |
| `#ffd9a0` | warm windows |
| `#8ec9ff` | cool windows |
| `#ff9a3c` | launch light and trail |
| `#e2543f` | rocket red |

- **Type:** Segoe UI Semibold, 48 px captions, key words amber.
- **Light:** Two searchlights, then the engine: at ignition it lights smoke, quay and facades in amber; the Earth has a blue rim.
- **Material:** Windows in two colours with 8% flicker, bloom only from true light sources, black water that mirrors everything with ripples.
- **Camera:** Locked tripod across the bay, as a long exposure demands.
- **Transition:** Fade, 0.5 s.
- **Sound:** Synth bed at 80 bpm, distant rumble that arrives late.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Skyline, rocket lit by two beams, reflection in the water | Beams cross on the nose, windows switch | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | One facade of 17 x 26 windows fills the frame | Windows switch on as a drawing of the open rocket, cyan and yellow floors climb to 90% | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Skyline again | Amber light spreads from the pad over city and water | Locked, no shake: the light is the event |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same place | The rocket is only a line of fire that climbs and bends, up and sideways at its sides | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Above the clouds, the city is a red glow below | A flash at the joint, the line continues thinner | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Night side of the Earth with city lights | A long amber arc grows round it behind the capsule | Locked |

## The look, as rules

- Windows in two warm and cool colours.
- Bloom at low opacity only.
- Fog matches the sky.

## How it moves

Slow push up the street. Windows flicker occasionally. The bright trail climbs.

## Pitfalls

- Too much bloom blows out the whole frame.
- Keep glows additive, small and layered.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/city-night-glow&play`
- **Render it again:** `node scripts/render-story.mjs city-night-glow --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *City night glow* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "City night glow" look from reel-skills.
Read styles/3d-and-cinematic/city-night-glow/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A single photograph with the shutter left open. Light is the only actor. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #03050f night, #1b2244 towers, #ffd9a0 warm windows, #8ec9ff cool windows, #ff9a3c launch light and trail, #e2543f rocket red.
Type: Segoe UI Semibold, 48 px captions, key words amber.
Light: Two searchlights, then the engine: at ignition it lights smoke, quay and facades in amber; the Earth has a blue rim.
Material: Windows in two colours with 8% flicker, bloom only from true light sources, black water that mirrors everything with ripples.
Camera: Locked tripod across the bay, as a long exposure demands.
Transition: Fade, 0.5 s.
Sound: Synth bed at 80 bpm, distant rumble that arrives late.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: Glow City

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

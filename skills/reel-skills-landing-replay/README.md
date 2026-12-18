# Event replay

A low-detail 3D reconstruction: the path as a dotted line, ghost positions at fixed intervals, a replay HUD.

[![Storyboard of the rocket story in the Event replay look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/landing-replay.mp4)

**[Watch the 24 second example](../../../showcase/rocket/landing-replay.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js · HyperFrames for the HUD |
| Cost | free, local |

**Use it when:** Incident reconstructions, sports plays, "how it unfolded".
**Skip it when:** Content that must look photographic.

## The idea

Post-flight review. The distance between ghosts is the argument: wider gaps mean faster.

## Art direction

| Colour | Use |
|---|---|
| `#0e1a24` | space |
| `#35e0ff` | path and ghosts |
| `#ffa53c` | fuel and dropped stage |
| `#ff4a4a` | target ring |
| `#dfe7ee` | solid craft |
| `#5b7085` | grid |

- **Type:** Consolas 22 to 30 px for the HUD, Segoe UI bold for captions.
- **Light:** Neutral key on the solid craft only. Wireframes are unlit.
- **Material:** Plain matte low-poly body, 1.5 px wireframes, grid floor of 2 units.
- **Camera:** Free analyst camera: jumps to the best angle for each question, then moves slowly. A 2 % push runs under every beat.
- **Transition:** Cut, the scrub bar jumps to the next mark.
- **Sound:** Pulse bed at 104 bpm, a tick per ghost.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Grid, wire tower, solid rocket, red ring far above | The ring is marked target: orbit ?, the scrub bar starts at PAD | Slow orbit |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer | Hull turns transparent, tanks fill, panel FUEL+OXYGEN 90% | Push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back | Note 1 ghost = 0.4 s; ghosts pile up at first, then spread; GAS down, ROCKET up | Rises |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Side view | A fan shows the tilt angle, ghosts follow the bend | Follows |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two craft | Amber ghosts fall with the empty tank, cyan ghosts get wider: wider gaps = faster | Pulls back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Wire Earth, red ring | The craft locks on the ring, TARGET REACHED | Slow orbit |

## The look, as rules

- Wireframe ghosts, solid hero.
- Cyan path, red target ring.
- Monospace HUD.

## How it moves

The playhead moves along the path; ghosts appear at each interval; the HUD values tick.

## Pitfalls

- Mark reconstructions as reconstructions. Do not imply real footage.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/landing-replay&play`
- **Render it again:** `node scripts/render-story.mjs landing-replay --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Event replay* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Event replay" look from reel-skills.
Read styles/3d-and-cinematic/landing-replay/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Post-flight review. The distance between ghosts is the argument: wider gaps mean faster. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0e1a24 space, #35e0ff path and ghosts, #ffa53c fuel and dropped stage, #ff4a4a target ring, #dfe7ee solid craft, #5b7085 grid.
Type: Consolas 22 to 30 px for the HUD, Segoe UI bold for captions.
Light: Neutral key on the solid craft only. Wireframes are unlit.
Material: Plain matte low-poly body, 1.5 px wireframes, grid floor of 2 units.
Camera: Free analyst camera: jumps to the best angle for each question, then moves slowly. A 2 % push runs under every beat.
Transition: Cut, the scrub bar jumps to the next mark.
Sound: Pulse bed at 104 bpm, a tick per ghost.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: replay / reconstruction entries

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

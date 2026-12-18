# Glowing process + host

A translucent sphere with a tiny model inside, a backlit stage; a host sits in a corner and captions highlight per word.

[![Storyboard of the rocket story in the Glowing process + host look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/process-3d-host.mp4)

**[Watch the 24 second example](../../../showcase/rocket/process-3d-host.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js or Blender · reel-skills-host-corner and reel-skills-word-highlight-caption skills |
| Cost | free, local, GPU helps |

**Use it when:** How something is made: factories, materials, assembly.
**Skip it when:** Abstract topics.

## The idea

A science show with one prop. The glass ball is the laboratory, the host is the size of the viewer.

## Art direction

| Colour | Use |
|---|---|
| `#05070f` | stage |
| `#3a57c8` | blue key |
| `#ff7a4d` | warm rim |
| `#eef2fb` | model |
| `#8fb4ff` | orbit |
| `#ffc06a` | labels |

- **Type:** Segoe UI. STEP n OF 6 in grey capitals, step title in white, caption 50 px with the spoken word lit.
- **Light:** Blue key from the left, warm rim from the right, black surroundings; the model has its own small light inside the ball.
- **Material:** Clear glass with thickness and a coloured edge, satin plinth, soft plastic host.
- **Camera:** The stage stays in one position with a 2 degree drift and a slow 2 % push, so steps can be compared.
- **Transition:** Fade of the ball content only, 0.3 s; stage and host stay.
- **Sound:** Pulse bed at 92 bpm, a chime per step.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Glass ball on a plinth, model rocket inside, host at the lower left | The host looks at the ball and raises an arm | Drift |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same stage | Rocket front opens, levels climb, 90% stands left of it | Drift |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same stage | Smoke fills the bottom of the ball and stays inside the glass | Drift |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same stage | The model leans over in the ball, smoke trails behind it | Drift |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Same stage | The empty stage drops to the floor of the ball, label empty | Drift |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | The ball now holds the Earth | The upper stage circles outside the glass, the host follows it with its head | Drift |

## The look, as rules

- Dark stage, one blue key, one warm rim.
- Glass with transmission and thickness.
- Step label in light grey.

## How it moves

The inner object assembles in 3 steps; the glass glints; captions light up word by word.

## Pitfalls

- Transmission is heavy. Render at half size and upscale if needed.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/process-3d-host&play`
- **Render it again:** `node scripts/render-story.mjs process-3d-host --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Glowing process + host* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Glowing process + host" look from reel-skills.
Read styles/3d-and-cinematic/process-3d-host/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A science show with one prop. The glass ball is the laboratory, the host is the size of the viewer. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #05070f stage, #3a57c8 blue key, #ff7a4d warm rim, #eef2fb model, #8fb4ff orbit, #ffc06a labels.
Type: Segoe UI. STEP n OF 6 in grey capitals, step title in white, caption 50 px with the spoken word lit.
Light: Blue key from the left, warm rim from the right, black surroundings; the model has its own small light inside the ball.
Material: Clear glass with thickness and a coloured edge, satin plinth, soft plastic host.
Camera: The stage stays in one position with a 2 degree drift and a slow 2 % push, so steps can be compared.
Transition: Fade of the ball content only, 0.3 s; stage and host stay.
Sound: Pulse bed at 92 bpm, a chime per step.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Author reference: glass marble process video (inferred method)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

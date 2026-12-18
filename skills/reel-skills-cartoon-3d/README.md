# Toon 3D

Cel-shaded 3D with a hard terminator, ink outline, rim light and chibi proportions.

[![Storyboard of the rocket story in the Toon 3D look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/cartoon-3d.mp4)

**[Watch the 24 second example](../../../showcase/rocket/cartoon-3d.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **shipped**. The author has published real videos in this look, and the rocket story is rendered in this repo. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Blender (EEVEE) or Three.js MeshToonMaterial · HyperFrames assembly |
| Cost | free, local, GPU helps |

**Use it when:** Character stories, friendly explainers.
**Skip it when:** Realism.

## The idea

Saturday-morning series, episode one. Captain wants to go to orbit, Bolt does the maths and gets blown over.

## Art direction

| Colour | Use |
|---|---|
| `#3aa7ff` | day sky |
| `#7ed957` | hills |
| `#fff6e8` | hull |
| `#ff5a5f` | red |
| `#ff8a3d` | suit and flame |
| `#4b3f8f` | outline and bands |
| `#ffc83d` | yellow ring |

- **Type:** Arial Rounded / Baloo, 54 px, white with an indigo outline. Comic words as stickers.
- **Light:** Hard key from the upper left, terminator as one clean edge, pale blue rim on the right.
- **Material:** Toon ramp with four steps, inverted-hull outline of 3 px in indigo, no textures.
- **Camera:** Shoulder height of the characters, 36 degree lens, short pushes.
- **Transition:** Iris on the character who speaks next, 0.45 s.
- **Sound:** Pulse bed at 120 bpm, boings and pops, big cartoon boom.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pad with both characters in front of the rocket | Captain looks up, a ? pops over its head, Bolt blinks | Push 1 unit |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Burst background, open rocket | Captain points at the tanks while they fill, 90% sticker | Push toward the tanks |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Low angle with smoke balls | FWOOM!, Captain is in the window, Bolt is blown over in the foreground | Shake and tilt |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sky with streaks | wheee!, the rocket leans, smoke balls in a row behind it | Flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet space, yellow moon | POP!, the stage spins away, Captain looks back | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with a highlight | Captain sits on the nose and swings both legs, speed on top | Locked |

## The look, as rules

- 3 to 4 shading bands.
- Inverted-hull outline.
- Cool rim light.
- Rounded proportions.

## How it moves

Characters act on short clips (idle, walk, point). Camera uses simple cuts and slow pushes.

## Pitfalls

- Outlines break at very small sizes.
- Keep face morphs simple.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/cartoon-3d&play`
- **Render it again:** `node scripts/render-story.mjs cartoon-3d --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Toon 3D* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Toon 3D" look from reel-skills.
Read styles/3d-and-cinematic/cartoon-3d/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Saturday-morning series, episode one. Captain wants to go to orbit, Bolt does the maths and gets blown over. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #3aa7ff day sky, #7ed957 hills, #fff6e8 hull, #ff5a5f red, #ff8a3d suit and flame, #4b3f8f outline and bands, #ffc83d yellow ring.
Type: Arial Rounded / Baloo, 54 px, white with an indigo outline. Comic words as stickers.
Light: Hard key from the upper left, terminator as one clean edge, pale blue rim on the right.
Material: Toon ramp with four steps, inverted-hull outline of 3 px in indigo, no textures.
Camera: Shoulder height of the characters, 36 degree lens, short pushes.
Transition: Iris on the character who speaks next, 0.45 s.
Sound: Pulse bed at 120 bpm, boings and pops, big cartoon boom.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Author Blender story kit
- its-applied-ai cartoon 3D

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

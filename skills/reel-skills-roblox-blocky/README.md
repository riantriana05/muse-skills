# Roblox-style 3D

Soft rounded blocky avatars with dot faces on smooth plastic parts, neon trim, one strong light and bloom.

[![Storyboard of the rocket story in the Roblox-style 3D look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/roblox-blocky.mp4)

**[Watch the 24 second example](../../../showcase/rocket/roblox-blocky.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (rounded boxes) · canvas bloom pass · HyperFrames for word captions |
| Cost | free, local |

**Use it when:** Story shorts and "this happened in game" skits told with captions.
**Skip it when:** Realistic subjects, long dialogue.

## The idea

Two block friends launch a rocket and end up riding it. Comedy first, physics in the props.

## Art direction

| Colour | Use |
|---|---|
| `#5d6bff` | sky and buildings |
| `#ff6fb0` | neon pink |
| `#27d8ff` | neon cyan |
| `#ff3347` | rocket red |
| `#ff9a1f` | orange shirt and fuel |
| `#f3f4f8` | plastic |
| `#ffd21f` | captions |

- **Type:** One word at a time, Arial Black 92 px in yellow or white with a thick black outline.
- **Light:** Strong warm key, blue-violet fill, neon strips as rim lights. Bright areas bloom with a screen blend at about 45%.
- **Material:** Smooth plastic with rounded edges and a soft highlight. Faces are stickers: two dots and one mouth shape.
- **Camera:** One fixed angle per beat with a 1 unit push, 38 degree lens at avatar height.
- **Transition:** Cut on the beat.
- **Sound:** Pulse bed at 126 bpm, boings, pops, one boom.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Both avatars from behind at the pad, tower left, pink and blue blocks behind | They look up, one scratches its head: ORBIT? | Slow push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The orange one leans on the open rocket | It cheers as the tanks fill, neon sign 90% | Push toward the tanks |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Wide low angle | Smoke knocks one over, the other stares into the lens with huge eyes | Shake, then tilt up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Both sit on the flying rocket | Arms up, hair flattened, sign SIDEWAYS | Camera flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Space | The purple one is still on the dropped stage and waves: BYE! | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Glossy Earth, cyan ring | The orange one sits on the upper stage and looks down, speed sign above | Locked |

## The look, as rules

- Torso, head, arms and legs are rounded boxes with a small bevel. Faces are two dots and a line or a shock mouth, drawn on the head.
- Plastic is smooth and slightly shiny. One warm key light, cool fill, and neon strips (red, cyan, magenta) for accents.
- Fake bloom: a blurred, brightened copy of the frame composited with screen blend at 40 to 55%.
- Captions are big, yellow, outlined in black, one word at a time.
- Build your own avatars and set. Do not use Roblox logos, avatars or assets.

## How it moves

Hard cuts between 3 to 5 fixed shots, each with a slow push or a drift. Avatars move in stiff, readable poses: a knock is three beats, a shock is brows up and arms out. Captions appear word by word.

## Pitfalls

- Bloom and exposure blow out fast. Lower the exposure before you raise the bloom.
- Nothing may hide the thing the story is about (a door behind a hill, a screen behind a frame). Check each shot in a still.
- There is no voice here; timing the captions to a fixed script is what keeps it readable.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/roblox-blocky&play`
- **Render it again:** `node scripts/render-story.mjs roblox-blocky --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Roblox-style 3D* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Roblox-style 3D" look from reel-skills.
Read styles/game-and-retro/roblox-blocky/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Two block friends launch a rocket and end up riding it. Comedy first, physics in the props. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #5d6bff sky and buildings, #ff6fb0 neon pink, #27d8ff neon cyan, #ff3347 rocket red, #ff9a1f orange shirt and fuel, #f3f4f8 plastic, #ffd21f captions.
Type: One word at a time, Arial Black 92 px in yellow or white with a thick black outline.
Light: Strong warm key, blue-violet fill, neon strips as rim lights. Bright areas bloom with a screen blend at about 45%.
Material: Smooth plastic with rounded edges and a soft highlight. Faces are stickers: two dots and one mouth shape.
Camera: One fixed angle per beat with a 1 unit push, 38 degree lens at avatar height.
Transition: Cut on the beat.
Sound: Pulse bed at 126 bpm, boings, pops, one boom.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Also in this look

- [studies/roblox-bunker](../../../studies/roblox-bunker/): a separate motion study, two blocky avatars in a neon corridor. [Video](../../../studies/videos/roblox-bunker.mp4)

## Sources

- A Roblox story reel supplied by the author (look reference only, not included here)
- laSenu/roblox-in-this-town (link only: it drives Roblox Studio, which this style does not need)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

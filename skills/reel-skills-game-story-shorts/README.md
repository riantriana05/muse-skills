# Voxel game shorts

Voxel world of cubes with per-block colour noise and chunky outlined HUD text.

[![Storyboard of the rocket story in the Voxel game shorts look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/game-story-shorts.mp4)

**[Watch the 24 second example](../../../showcase/rocket/game-story-shorts.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Game & retro eras |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js · Blender (cubes, no textures from games) |
| Cost | free, local |

**Use it when:** Story shorts set in blocky game worlds.
**Skip it when:** Brand-sensitive content. Do not use real game assets.

## The idea

Somebody plays a block game and beats it by reaching orbit. Every lesson is a game mechanic.

## Art direction

| Colour | Use |
|---|---|
| `#5f9df0` | sky |
| `#6fb03f` | grass |
| `#8c6239` | earth |
| `#ece9e0` | quartz white |
| `#d13a2f` | red blocks |
| `#3c4048` | dark blocks |
| `#ffe14a` | key words |

- **Type:** Bitmap font with a hard shadow, 4 px pixels. Toasts in a dark box with an icon.
- **Light:** One sun from the upper left, hemisphere fill, darker underside of blocks. No bloom.
- **Material:** 16 x 16 textures with pixel noise and nearest-neighbour sampling, rendered at 360 x 640 and doubled.
- **Camera:** First person at eye height with hand bob, third person for the flight.
- **Transition:** Hard cut, like jumping between two saved clips of a game.
- **Sound:** Chip bed at 118 bpm, block clicks, coin for toasts, hurt sound when hearts drop.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | First person: meadow, red tower, nearly finished rocket | The hand places the last white blocks, crosshair follows | Hand bob, small turn |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The player steps close, the front wall breaks block by block | Water-blue and lava-orange fill the shafts, the XP number runs to 90 | Step forward |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back | White particle blocks burst, three hearts are lost, the rocket leaves | Looks up, shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Third person in the air, landscape far below | A chain of white blocks marks the path, SIDEWAYS | Flies alongside |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Night | The empty stage shatters into small cubes, toast STAGE DROPPED / SPEED + | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Block Earth | The capsule circles, toast GOAL REACHED! / ORBIT, speed at the left | Locked |

## The look, as rules

- Cubes with ±7% colour noise.
- Hemisphere + one directional light.
- Thick outlined caption.
- Textures are 16 x 16, painted in code with per-pixel noise, drawn nearest-neighbour. Build your own cube mobs and blocks.
- Open in first person (hands, hotbar, hearts) and cut to third person to show the whole scene.
- HUD numbers (counts, hearts) change on the beat of the sound, and a doubling count (1, 2, 4, 8, ...) is an easy, readable gag.

## How it moves

Camera orbits slowly; blocks build or break in waves. Captions are big and outlined.

## Pitfalls

- Never use assets or skins from a commercial game.
- Keep poly count low.
- The reference repo (claude-shorts-skills) is a look reference only. No game textures, skins or code are copied here.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=game-and-retro/game-story-shorts&play`
- **Render it again:** `node scripts/render-story.mjs game-story-shorts --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Voxel game shorts* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Voxel game shorts" look from reel-skills.
Read styles/game-and-retro/game-story-shorts/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Somebody plays a block game and beats it by reaching orbit. Every lesson is a game mechanic. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #5f9df0 sky, #6fb03f grass, #8c6239 earth, #ece9e0 quartz white, #d13a2f red blocks, #3c4048 dark blocks, #ffe14a key words.
Type: Bitmap font with a hard shadow, 4 px pixels. Toasts in a dark box with an icon.
Light: One sun from the upper left, hemisphere fill, darker underside of blocks. No bloom.
Material: 16 x 16 textures with pixel noise and nearest-neighbour sampling, rendered at 360 x 640 and doubled.
Camera: First person at eye height with hand bob, third person for the flight.
Transition: Hard cut, like jumping between two saved clips of a game.
Sound: Chip bed at 118 bpm, block clicks, coin for toasts, hurt sound when hearts drop.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Also in this look

- [studies/voxel-hens](../../../studies/voxel-hens/): a separate motion study, a first-person voxel walk to a house full of hens. [Video](../../../studies/videos/voxel-hens.mp4)

## Sources

- Finn Blender workflows W04, W06 to W08 (concepts only)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

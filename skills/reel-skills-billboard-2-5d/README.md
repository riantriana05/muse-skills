# 2.5D billboards

Flat 2D sprites standing in a real 3D world; the camera moves and layers slide at different speeds.

[![Storyboard of the rocket story in the 2.5D billboards look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/billboard-2-5d.mp4)

**[Watch the 24 second example](../../../showcase/rocket/billboard-2-5d.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js or React Three Fiber · HyperFrames |
| Cost | free, local |

**Use it when:** Animated 2D characters in a world with depth. Cheap but rich.
**Skip it when:** Camera moves that look behind the sprites.

## The idea

A stage set outdoors. Everything is a painted board on a stick, and the sun proves it.

## Art direction

| Colour | Use |
|---|---|
| `#8fd3ea` | sky |
| `#f9dcb8` | horizon |
| `#3f9b6b` | pines |
| `#f7b733` | flowers, flame |
| `#f2684a` | rocket and signs |
| `#fbd3a6` | clouds at dusk |
| `#22335e` | night |

- **Type:** Trebuchet MS bold, 52 px. Place names are painted on wooden signs.
- **Light:** Sun behind the boards: long shadows fall toward the viewer on the lawn grid.
- **Material:** Alpha-cut painted planes with a slightly darker edge; lawn with a chalk grid for scale.
- **Camera:** Trucks right by 3 to 6 units per beat, never rotates, so the layers separate.
- **Transition:** Slide, 0.4 s.
- **Sound:** Lo-fi bed at 100 bpm, wooden pops for boards.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Flowers in front, sign ORBIT?, two spectators, rocket, pines, clouds: six depths | Boards sway a little, a spectator lifts an arm | Truck right 3 units |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, the rocket board has a window with two tanks | Levels rise, the sign reads 90% | Truck and push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same meadow | Cloud boards pop up on sticks, the sign flips to UP!, the rocket board lifts | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Sky with balloons, birds and clouds | Round boards mark the path | Truck right 6 units |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Dusk above the clouds, large moon | Two boards drift apart at different depths | Truck right |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Star boards, Earth as a disc with a dotted ring | The rocket passes in front of and behind the disc | Truck right 2 units |

## The look, as rules

- Four or more depth layers.
- Sprites use alpha textures.
- A grid or ground plane for scale.

## How it moves

Sprites are planes facing the camera. Slide the camera 3 to 6 units sideways: the near layers move more than the far ones.

## Pitfalls

- Never rotate the camera more than about 15 degrees or the planes reveal themselves.
- Keep sprite resolution at 2x.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/billboard-2-5d&play`
- **Render it again:** `node scripts/render-story.mjs billboard-2-5d --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *2.5D billboards* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "2.5D billboards" look from reel-skills.
Read styles/3d-and-cinematic/billboard-2-5d/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A stage set outdoors. Everything is a painted board on a stick, and the sun proves it. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #8fd3ea sky, #f9dcb8 horizon, #3f9b6b pines, #f7b733 flowers, flame, #f2684a rocket and signs, #fbd3a6 clouds at dusk, #22335e night.
Type: Trebuchet MS bold, 52 px. Place names are painted on wooden signs.
Light: Sun behind the boards: long shadows fall toward the viewer on the lawn grid.
Material: Alpha-cut painted planes with a slightly darker edge; lawn with a chalk grid for scale.
Camera: Trucks right by 3 to 6 units per beat, never rotates, so the layers separate.
Transition: Slide, 0.4 s.
Sound: Lo-fi bed at 100 bpm, wooden pops for boards.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes W05, 2.5D character clips research

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

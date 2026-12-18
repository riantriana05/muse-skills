# Stickman

2.5D stickman: a real perspective ground and painted backdrops that parallax, ink-drawn stick people standing in it as billboards, a camera that moves.

[![Storyboard of the rocket story in the Stickman look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/stickman.mp4)

**[Watch the 24 second example](../../../showcase/rocket/stickman.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js (planes + canvas textures) · Canvas 2D for the ink line and faces · HyperFrames for captions |
| Cost | free, local |

**Use it when:** Fast faceless storytelling and humour.
**Skip it when:** Anything that needs realistic emotion.

## The idea

Two friends watch a launch. One asks, the other explains, and both end up standing on the planet they were talking about.

## Art direction

| Colour | Use |
|---|---|
| `#63bdf2` | sky |
| `#8fce6b` | grass |
| `#ecd3a0` | path |
| `#e5483a` | rocket and key arrows |
| `#ffc83a` | helmet |
| `#10163c` | space |

- **Type:** Segoe Print, 45 px captions with a dark outline. Bubbles are hand-drawn ovals with a tail.
- **Light:** Flat daylight. Each figure has an oval shadow on the ground so it stands in the scene.
- **Material:** Black ink line of 9 px on paper-white heads; sets are painted flats with a thin dark edge.
- **Camera:** Perspective camera at eye height: dolly in during talk, tilt up at lift-off, whip pan between beats.
- **Transition:** Whip pan, 0.4 s.
- **Sound:** Lo-fi bed at 108 bpm, boings on reactions.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Path leading to the rocket, hills and mountains in four depths, two people at the sides | The left one points and asks to orbit?, the helmet one turns around | Slow dolly toward the rocket |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, open rocket on a red circle, people small at its feet | They watch the tanks fill, 90% is written in the sky | Push in from 24 to 16 units |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Back behind the people | gas down! - both throw their arms up, round clouds roll at them, hats shake | Camera recoils, then tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Same field, rocket high up | The helmet one points along the sky: sideways! | Pan follows the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Space, the rocket is large on a diagonal | A small astronaut waves at the falling tank: bye, tank! | Slow orbit of 10 degrees |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Small Earth with both people standing on top | They turn their heads after the capsule that passes over them | Slow pull back |

## The look, as rules

- People are drawn on a canvas (thick round-capped limbs, one big head, a face made of 3 to 5 strokes) and placed in a 3D scene as upright billboards, so the camera can move past them.
- The ground is a real plane in perspective with a path; sky, clouds, mountains and hills sit at different depths and shift at different speeds.
- Speech bubbles are hand-drawn ovals with a tail pointing at the speaker, drawn last on top.
- Black ink on a bright, simple world. The characters stay simple; the set carries the detail.

## How it moves

The camera dollies slowly during dialogue and whip-pans on the big beat. People are redrawn with a wobbling ink line at 8 to 12 fps while the camera and the rest of the world run at the full frame rate. Reaction beats are exaggerated: eyes widen, brows jump, mouth opens.

## Pitfalls

- Side-on flat stickman is the 2D version. If the brief says 2.5D do not flatten the world.
- Keep camera tilt under about 12 degrees or billboards start to look like cardboard.
- Check bubble overlap and the tail draw order in stills before rendering.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/stickman&play`
- **Render it again:** `node scripts/render-story.mjs stickman --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Stickman* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Stickman" look from reel-skills.
Read styles/flat-and-sticker/stickman/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Two friends watch a launch. One asks, the other explains, and both end up standing on the planet they were talking about. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #63bdf2 sky, #8fce6b grass, #ecd3a0 path, #e5483a rocket and key arrows, #ffc83a helmet, #10163c space.
Type: Segoe Print, 45 px captions with a dark outline. Bubbles are hand-drawn ovals with a tail.
Light: Flat daylight. Each figure has an oval shadow on the ground so it stands in the scene.
Material: Black ink line of 9 px on paper-white heads; sets are painted flats with a thin dark edge.
Camera: Perspective camera at eye height: dolly in during talk, tilt up at lift-off, whip pan between beats.
Transition: Whip pan, 0.4 s.
Sound: Lo-fi bed at 108 bpm, boings on reactions.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Also in this look

- [studies/stick-launch](../../../studies/stick-launch/): a separate motion study, a 2.5D stickman who forgets the fuel. [Video](../../../studies/videos/stick-launch.mp4)

## Sources

- directing-stickman-videos (external skill, link only)
- its-applied-ai.com/r/styles #42 "Stickman" (rocket launch)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

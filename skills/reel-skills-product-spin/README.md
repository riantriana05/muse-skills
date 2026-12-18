# Product spin

Glossy metal hero on a seamless dark backdrop, big soft key light and a faint floor reflection.

[![Storyboard of the rocket story in the Product spin look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/product-spin.mp4)

**[Watch the 24 second example](../../../showcase/rocket/product-spin.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Blender or Three.js (environment map) |
| Cost | free, local, GPU helps |

**Use it when:** Product reveals, ads, launches.
**Skip it when:** Matte, shapeless objects.

## The idea

The launch as a watch commercial. The object stays calm, the light moves.

## Art direction

| Colour | Use |
|---|---|
| `#050608` | studio black |
| `#d9dee6` | brushed steel |
| `#16181d` | black lacquer |
| `#e2aa62` | brass and key words |
| `#4fb0ff` | oxygen and flame |
| `#ffa23f` | fuel |

- **Type:** Segoe UI Light, 48 px captions, 90 px numbers, one thin brass rule.
- **Light:** Two strip softboxes and a cool rim, all seen as reflections. Nothing lights the background except a faint blue glow.
- **Material:** Anisotropic steel at roughness 0.25, lacquer with clearcoat, brass rings. Floor mirrors at 20% and fades after one rocket width.
- **Camera:** Orbit of 40 to 70 degrees per beat on a 28 degree lens, speed constant.
- **Transition:** Dip to black, 0.5 s.
- **Sound:** Epic bed at 76 bpm, a low shimmer when a highlight crosses, muted engine.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Full object on a mirror floor | A highlight walks from the fin to the nose | Orbit 50 degrees |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Waist of the rocket, sleeve open | Blue and amber volumes light up inside, 90% - fuel and oxygen | Push and orbit 20 degrees |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Full object, fins at the lower third | A blue-white flame ignites, rings of light run over the floor | Rises slowly |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Object lies on a diagonal, word sideways | Strip light runs along the whole body once | Orbit along the axis |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two parts, word lighter | The joint opens like a watch case, second flame | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Black globe with steel continents, hairline ring | The upper part crosses the highlight | Orbit 15 degrees |

## The look, as rules

- Bright rim light in a cool colour.
- Floor reflection at 20% opacity.
- Minimal type in a thin weight.

## How it moves

Turntable rotation 360 degrees over the clip or an orbit camera. Highlights slide across the surface.

## Pitfalls

- A bad environment map makes metal look grey. Add real highlight shapes.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/product-spin&play`
- **Render it again:** `node scripts/render-story.mjs product-spin --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Product spin* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Product spin" look from reel-skills.
Read styles/3d-and-cinematic/product-spin/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The launch as a watch commercial. The object stays calm, the light moves. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #050608 studio black, #d9dee6 brushed steel, #16181d black lacquer, #e2aa62 brass and key words, #4fb0ff oxygen and flame, #ffa23f fuel.
Type: Segoe UI Light, 48 px captions, 90 px numbers, one thin brass rule.
Light: Two strip softboxes and a cool rim, all seen as reflections. Nothing lights the background except a faint blue glow.
Material: Anisotropic steel at roughness 0.25, lacquer with clearcoat, brass rings. Floor mirrors at 20% and fades after one rocket width.
Camera: Orbit of 40 to 70 degrees per beat on a 28 degree lens, speed constant.
Transition: Dip to black, 0.5 s.
Sound: Epic bed at 76 bpm, a low shimmer when a highlight crosses, muted engine.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Finn notes G06
- its-applied-ai product entries
- its-applied-ai.com/r/styles #12 "CGI Product" (Three.js, https://github.com/mrdoob/three.js)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

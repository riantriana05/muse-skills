# Liminal space

An empty, over-lit corridor with a vanishing point and wrong-coloured carpet; the subject tiny and far.

[![Storyboard of the rocket story in the Liminal space look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/liminal-horror.mp4)

**[Watch the 24 second example](../../../showcase/rocket/liminal-horror.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | 3D & cinematic |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | three.js (kit/vendor, through kit/story-3d.js) · Canvas 2D for captions and overlays (kit/story-kit.js) · FFmpeg |
| You could also build it with | Three.js or Blender |
| Cost | free, local |

**Use it when:** Unease, "something is off" stories, backrooms-style hooks.
**Skip it when:** Gore or real-place claims.

## The idea

Somewhere this office has no exits, and somebody parked a rocket in it. The physics stays correct, which makes it worse.

## Art direction

| Colour | Use |
|---|---|
| `#b7a24a` | wallpaper |
| `#7d6233` | carpet |
| `#fff8d4` | ceiling light |
| `#0f4a2a` | exit sign |
| `#e9e6d6` | hull |
| `#8a3a30` | dull red |

- **Type:** Arial Narrow 46 px, no highlight colour. All information stands on green light-box signs.
- **Light:** Ceiling panels only, flat and greenish; one in seven flickers. No shadows with a clear direction.
- **Material:** Stained wallpaper with vertical stripes, damp carpet, dusty hull. Heavy grain, 6% barrel distortion.
- **Camera:** Walking speed forward at eye height, no acceleration. Nothing else moves unless it must.
- **Transition:** Hard cut in silence.
- **Sound:** No music. Mains hum, light ticks, distant steps, a dull thud for the engine.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Corridor with a vanishing point, rocket in the middle distance, sign ORBIT ? | Nothing happens, one panel flickers | Slow walk forward |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Standing before the open rocket, sign counts to 90 % | Two murky liquids rise without a sound | Stops |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back, sign GAS down, ROCKET up | Smoke crawls along the floor, the rocket leaves through a hole in the ceiling | Walks backward |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | The same corridor, the rocket now flies down it away from us, sign SIDEWAYS | It gets smaller, the corridor does not end | Follows without gaining |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Sign turns from EMPTY to LIGHTER | The stage falls on the carpet and stays there | Walks past it |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Curved corridor with a window band, Earth outside, sign 7.8 KM/S | The rocket passes the same window every 1.6 seconds | Stands still |

## The look, as rules

- Yellow wallpaper, brown carpet, ceiling tiles.
- Fluorescent flat light.
- Heavy grain.

## How it moves

Very slow forward walk. One light flickers. Nothing else moves.

## Pitfalls

- Silence matters more than visuals here.
- Keep to fictional spaces.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=3d-and-cinematic/liminal-horror&play`
- **Render it again:** `node scripts/render-story.mjs liminal-horror --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Liminal space* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Liminal space" look from reel-skills.
Read styles/3d-and-cinematic/liminal-horror/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Somewhere this office has no exits, and somebody parked a rocket in it. The physics stays correct, which makes it worse. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #b7a24a wallpaper, #7d6233 carpet, #fff8d4 ceiling light, #0f4a2a exit sign, #e9e6d6 hull, #8a3a30 dull red.
Type: Arial Narrow 46 px, no highlight colour. All information stands on green light-box signs.
Light: Ceiling panels only, flat and greenish; one in seven flickers. No shadows with a clear direction.
Material: Stained wallpaper with vertical stripes, damp carpet, dusty hull. Heavy grain, 6% barrel distortion.
Camera: Walking speed forward at eye height, no acceleration. Nothing else moves unless it must.
Transition: Hard cut in silence.
Sound: No music. Mains hum, light ticks, distant steps, a dull thud for the engine.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: liminal

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

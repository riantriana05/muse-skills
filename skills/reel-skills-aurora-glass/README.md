# Aurora & glass

Huge blurred colour fields with frosted cards that blur what is behind them.

[![Storyboard of the rocket story in the Aurora & glass look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/aurora-glass.mp4)

**[Watch the 24 second example](../../../showcase/rocket/aurora-glass.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · CSS backdrop-filter, or Canvas blur |
| Cost | free, local |

**Use it when:** Premium, calm tech and AI content.
**Skip it when:** Busy information.

## The idea

A calm wallpaper that explains a launch. Nothing hurries, glass shows what matters.

## Art direction

| Colour | Use |
|---|---|
| `#1b1446` | night |
| `#ff8fb1` | rose |
| `#7a5cff` | violet |
| `#37c8ff` | cyan |
| `#ffb35c` | amber |
| `#36f0b4` | green for orbit |
| `#ffffff` | glass edge |

- **Type:** Segoe UI Variable Light, one word per scene up to 92 px; captions 46 px without highlight colour.
- **Light:** Four colour fields move behind the glass, 1 cycle in 20 s. Glass takes their colour and adds a bright upper edge.
- **Material:** Frosted glass: 14% white, 26 px blur of the background, 1.6 px hairline. Rocket in pearl grey.
- **Camera:** Locked, objects drift by 10 to 20 px.
- **Transition:** Cross-fade of colour fields, 0.9 s.
- **Sound:** Lo-fi bed at 70 bpm, soft chimes, the boom is kept low.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Rose and cyan fields, rocket behind a wide glass card | The word orbit? appears in the card | Drift |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Amber and blue fields, two glass tubes | Cyan and amber liquids rise, small capsule rocket beside them shows the 10% | Drift |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Coral field | A glass bar on the floor bends, chips up and down part | Drift up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Cyan field | A capsule forms round the rocket and leans until it lies, sideways | Drift right |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Violet and green fields | The capsule narrows in the middle and divides, the lower one loses its colour | Drift apart |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Green and violet fields, glass Earth | The small capsule runs on a hairline ring, 7.8 above, km/s below | Drift |

## The look, as rules

- Cards: 14% white fill, blur 26 px, 1.6 px bright hairline.
- Three to four colour blobs.
- Large, short sentences.

## How it moves

Colour blobs drift slowly. Cards fade and rise 20 px. Never fast.

## Pitfalls

- Backdrop blur is expensive. Pre-blur if rendering is slow.
- Keep contrast above 4.5:1.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/aurora-glass&play`
- **Render it again:** `node scripts/render-story.mjs aurora-glass --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Aurora & glass* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Aurora & glass" look from reel-skills.
Read styles/ui-type-abstract/aurora-glass/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A calm wallpaper that explains a launch. Nothing hurries, glass shows what matters. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #1b1446 night, #ff8fb1 rose, #7a5cff violet, #37c8ff cyan, #ffb35c amber, #36f0b4 green for orbit, #ffffff glass edge.
Type: Segoe UI Variable Light, one word per scene up to 92 px; captions 46 px without highlight colour.
Light: Four colour fields move behind the glass, 1 cycle in 20 s. Glass takes their colour and adds a bright upper edge.
Material: Frosted glass: 14% white, 26 px blur of the background, 1.6 px hairline. Rocket in pearl grey.
Camera: Locked, objects drift by 10 to 20 px.
Transition: Cross-fade of colour fields, 0.9 s.
Sound: Lo-fi bed at 70 bpm, soft chimes, the boom is kept low.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 aurora

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

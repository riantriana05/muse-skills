# Line graph

One line draws itself across a chart, event dots get callouts, the headline number counts with the line head.

[![Storyboard of the rocket story in the Line graph look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/line-graph.mp4)

**[Watch the 24 second example](../../../showcase/rocket/line-graph.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Data & charts |
| Status | **shipped**. The author has published real videos in this look, and the rocket story is rendered in this repo. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames (HTML + GSAP) · SVG or Canvas path |
| Cost | free, local, CPU only |

**Use it when:** Prices, rates, growth, anything with a history and a few turning points.
**Skip it when:** More than ~4 series, or data you have not verified.

## The idea

A newsroom chart that narrates a launch. Axes never leave; only the question they answer changes: height, share of weight, speed.

## Art direction

| Colour | Use |
|---|---|
| `#0d1526` | page |
| `#22304d` | grid |
| `#e8eefb` | ink |
| `#ffb02e` | height and fuel |
| `#4fc3f7` | sideways speed and oxygen |
| `#ff5d5d` | the staging event |

- **Type:** Bahnschrift. 96 px tabular headline number top right, 22 to 30 px axis labels, white callout cards with two lines at most.
- **Light:** None. Depth comes only from a soft gradient under the line.
- **Material:** Flat vector on navy. The rocket has one darker side stripe so it reads at 40 px wide.
- **Camera:** One fixed view of the chart with a slow 2 % push per beat. The data moves, the frame hardly does.
- **Transition:** Charts slide left like pages of one report, 0.36 s.
- **Sound:** Lo-fi bed at 92 bpm, a tick when a key word lands, a soft swish per page.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty height chart, 0 to 200 km. Rocket stands on the zero line, a dashed orange line at the top is labelled orbit | The dashed line draws itself, a grey arrow climbs toward it and a question mark lands beside it | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same axes, now share of weight in percent | An area curve swells to 90% with the open rocket riding its head, card: everything else 10% | Slow 2 % push, number counts top right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Height axis zoomed to the first 20 km | Line leaves zero, rocket sits above its head, white arrow up and orange arrow down have equal length | Slow 2 % push, small shake on ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two lines share the chart: orange height, blue sideways speed | Height bends, speed starts to climb, the rocket leans on the line head and a blue arrow grows sideways | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Weight left, 100% to 0 | The line falls steadily, then drops straight down at the red staging dot; a large rocket above separates at that frame | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Both lines complete over 9 minutes | Blue line catches orange at the top right, small Earth with orbit fades in on the left, headline lands on 7.8 km/s | Slow 2 % push, hold |

## The look, as rules

- One line, one accent colour. Grid at 12% opacity or less.
- Callouts are white cards, two lines max, with a pointer to the dot.
- Use tabular figures for the counting number so it does not jitter.
- Label only the axis start and end.

## How it moves

Animate the path (stroke-dashoffset 1 → 0) over about two thirds of the clip. Each event dot pops (scale 0 → 1.2 → 1) the frame the line head reaches it; its callout slides in 6 frames later. The big number follows the head.

## Pitfalls

- Never show a number you have not verified. Keep the source and check date in the video notes.
- Drive dots from narration word timestamps, not guessed seconds.
- The numbers in this preview are sample data.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=data-and-charts/line-graph&play`
- **Render it again:** `node scripts/render-story.mjs line-graph --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Line graph* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Line graph" look from reel-skills.
Read styles/data-and-charts/line-graph/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: A newsroom chart that narrates a launch. Axes never leave; only the question they answer changes: height, share of weight, speed. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0d1526 page, #22304d grid, #e8eefb ink, #ffb02e height and fuel, #4fc3f7 sideways speed and oxygen, #ff5d5d the staging event.
Type: Bahnschrift. 96 px tabular headline number top right, 22 to 30 px axis labels, white callout cards with two lines at most.
Light: None. Depth comes only from a soft gradient under the line.
Material: Flat vector on navy. The rocket has one darker side stripe so it reads at 40 px wide.
Camera: One fixed view of the chart with a slow 2 % push per beat. The data moves, the frame hardly does.
Transition: Charts slide left like pages of one report, 0.36 s.
Sound: Lo-fi bed at 92 bpm, a tick when a key word lands, a soft swish per page.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Author video: USD/IDR line chart, 1996–2026
- HyperFrames chart blocks

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

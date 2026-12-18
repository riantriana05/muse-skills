---
name: reel-skills-line-graph
description: Line graph look for vertical (9:16) video. One line draws itself across a chart, event dots get callouts, the headline number counts with the line head. Good for: Prices, rates, growth, anything with a history and a few turning points. Not for: More than ~4 series, or data you have not verified.
---

# Line graph

One line draws itself across a chart, event dots get callouts, the headline number counts with the line head.

- **Use it when:** Prices, rates, growth, anything with a history and a few turning points.
- **Skip it when:** More than ~4 series, or data you have not verified.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- One line, one accent colour. Grid at 12% opacity or less.
- Callouts are white cards, two lines max, with a pointer to the dot.
- Use tabular figures for the counting number so it does not jitter.
- Label only the axis start and end.

## How it moves
Animate the path (stroke-dashoffset 1 → 0) over about two thirds of the clip. Each event dot pops (scale 0 → 1.2 → 1) the frame the line head reaches it; its callout slides in 6 frames later. The big number follows the head.

## How the example tells a story in this look
Idea: A newsroom chart that narrates a launch. Axes never leave; only the question they answer changes: height, share of weight, speed.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty height chart, 0 to 200 km. Rocket stands on the zero line, a dashed orange line at the top is labelled orbit | The dashed line draws itself, a grey arrow climbs toward it and a question mark lands beside it | Slow 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same axes, now share of weight in percent | An area curve swells to 90% with the open rocket riding its head, card: everything else 10% | Slow 2 % push, number counts top right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Height axis zoomed to the first 20 km | Line leaves zero, rocket sits above its head, white arrow up and orange arrow down have equal length | Slow 2 % push, small shake on ignition |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Two lines share the chart: orange height, blue sideways speed | Height bends, speed starts to climb, the rocket leans on the line head and a blue arrow grows sideways | Slow 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Weight left, 100% to 0 | The line falls steadily, then drops straight down at the red staging dot; a large rocket above separates at that frame | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Both lines complete over 9 minutes | Blue line catches orange at the top right, small Earth with orbit fades in on the left, headline lands on 7.8 km/s | Slow 2 % push, hold |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames (HTML + GSAP); SVG or Canvas path.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Never show a number you have not verified. Keep the source and check date in the video notes.
- Drive dots from narration word timestamps, not guessed seconds.
- The numbers in this preview are sample data.

## Status
shipped: The author has published real videos in this look, and the rocket story is rendered in this repo.

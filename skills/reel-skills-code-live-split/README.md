# Code live split

The result renders on top while the code that makes it types out underneath, a small mascot in the corner.

[![Storyboard of the rocket story in the Code live split look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/code-live-split.mp4)

**[Watch the 24 second example](../../../showcase/rocket/code-live-split.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Pixel, dot & ASCII |
| Status | **showcase** · **inferred**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · typewriter with real syntax highlighting |
| Cost | free, local |

**Use it when:** Coding explainers and "how I built it".
**Skip it when:** Non-technical viewers.

## The idea

Live coding a launch in 26 lines. Remove a line and that part of the picture disappears.

## Art direction

| Colour | Use |
|---|---|
| `#0f1120` | editor |
| `#82aaff` | functions |
| `#c3e88d` | strings |
| `#f78c6c` | numbers |
| `#c792ea` | keywords |
| `#ffd166` | cursor and key words |
| `#ff6b6b` | rocket red |

- **Type:** Cascadia Mono 31 px for code, never smaller; captions Segoe UI 44 px.
- **Light:** Flat illustration above, dark editor below.
- **Material:** Simple vector scene with one-tone shading, editor with line numbers and a highlighted current line.
- **Camera:** Locked split: 55% result, 45% code.
- **Transition:** Cut above, the code scrolls on below so the program stays one file.
- **Sound:** Lo-fi bed at 94 bpm, one key click per two characters.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty dark result, empty file | sky, ground, stand(rocket), ask("orbit?"): each finished line adds its part | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket on the hill | open(rocket), level = pump(t) * 0.9, two fills: the tanks follow the variable | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same hill at dusk | fire(engine1, DOWN), lift(rocket, height), smoke(t): first flame, then height, then smoke | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Open sky | turn(rocket, tilt) leans it, trail("gold") adds the path, show prints degrees | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | High sky | if (empty(tank1)) drop(tank1): the condition becomes true and the stage falls | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Space | planet("earth"), orbit(rocket, speed): the ring appears with that line | Locked |

## The look, as rules

- Top 55% is the result, bottom 45% is the editor.
- Run the code you show. Compile the finished lines and let them draw the picture, or do not show code at all.
- At most five short lines per beat, at 30 px or more.
- Editor uses a dark syntax theme.
- Mascot in a corner, never on the code.

## How it moves

Lines type at 20 to 30 characters per second. When a line is finished the top half updates.

## Pitfalls

- The code on screen must really produce the result.
- Minimum 25 px font.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=pixel-dot-ascii/code-live-split&play`
- **Render it again:** `node scripts/render-story.mjs code-live-split --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Code live split* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Code live split" look from reel-skills.
Read styles/pixel-dot-ascii/code-live-split/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: Live coding a launch in 26 lines. Remove a line and that part of the picture disappears. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #0f1120 editor, #82aaff functions, #c3e88d strings, #f78c6c numbers, #c792ea keywords, #ffd166 cursor and key words, #ff6b6b rocket red.
Type: Cascadia Mono 31 px for code, never smaller; captions Segoe UI 44 px.
Light: Flat illustration above, dark editor below.
Material: Simple vector scene with one-tone shading, editor with line numbers and a highlighted current line.
Camera: Locked split: 55% result, 45% code.
Transition: Cut above, the code scrolls on below so the program stays one file.
Sound: Lo-fi bed at 94 bpm, one key click per two characters.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- Reference reel from the author (inferred method)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

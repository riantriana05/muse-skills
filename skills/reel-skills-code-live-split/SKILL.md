---
name: reel-skills-code-live-split
description: Code live split look for vertical (9:16) video. The result renders on top while the code that makes it types out underneath, a small mascot in the corner. Good for: Coding explainers and "how I built it". Not for: Non-technical viewers.
---

# Code live split

The result renders on top while the code that makes it types out underneath, a small mascot in the corner.

- **Use it when:** Coding explainers and "how I built it".
- **Skip it when:** Non-technical viewers.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Top 55% is the result, bottom 45% is the editor.
- Run the code you show. Compile the finished lines and let them draw the picture, or do not show code at all.
- At most five short lines per beat, at 30 px or more.
- Editor uses a dark syntax theme.
- Mascot in a corner, never on the code.

## How it moves
Lines type at 20 to 30 characters per second. When a line is finished the top half updates.

## How the example tells a story in this look
Idea: Live coding a launch in 26 lines. Remove a line and that part of the picture disappears.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Empty dark result, empty file | sky, ground, stand(rocket), ask("orbit?"): each finished line adds its part | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Rocket on the hill | open(rocket), level = pump(t) * 0.9, two fills: the tanks follow the variable | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same hill at dusk | fire(engine1, DOWN), lift(rocket, height), smoke(t): first flame, then height, then smoke | Locked |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Open sky | turn(rocket, tilt) leans it, trail("gold") adds the path, show prints degrees | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | High sky | if (empty(tank1)) drop(tank1): the condition becomes true and the stage falls | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Space | planet("earth"), orbit(rocket, speed): the ring appears with that line | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; typewriter with real syntax highlighting.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- The code on screen must really produce the result.
- Minimum 25 px font.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. How this look is made was worked out from reference reels, not from a published source. Verify on a short test clip first.

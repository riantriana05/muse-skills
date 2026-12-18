---
name: reel-skills-paper-relief-map
description: Paper relief map look for vertical (9:16) video. Contours as stacked sheets of paper with real shadows, a dotted route, a pop-up label. Good for: Places, terrain, spread of something over land. Not for: Anything not geographic.
---

# Paper relief map

Contours as stacked sheets of paper with real shadows, a dotted route, a pop-up label.

- **Use it when:** Places, terrain, spread of something over land.
- **Skip it when:** Anything not geographic.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#a9cdd3` | sea |
| `#dfe3c3` | beach |
| `#a9bf86` | lowland |
| `#c9b184` | hills |
| `#cf4632` | route and pins |
| `#e7a64a` | fuel |
| `#2c3a3f` | deep space |

- **Type:** Georgia bold captions on cream card, 47 px. Map labels on folded tags with a pin point.
- **Light:** Single light from the top left at about 35 degrees. Shadow offset is proportional to height: 12 px for a land band, up to 120 px for the rocket.
- **Material:** Stacked card with fibre, one colour per height band, lighter toward the top; sea has faint printed wave lines.
- **Camera:** Exactly vertical. In beat 2 the map is cut and shown from the side as a section. A 2 % push runs under every beat.
- **Transition:** Cross-fade of 0.4 s while the land slides out underneath.
- **Sound:** Lo-fi bed at 86 bpm, paper pops as bands stack.

## The look (keep these in every scene, not only the first)
- One colour per elevation band, getting lighter towards the top.
- Shadow blur 16 px, offset 12 px.
- Sea has faint wave lines.

## How it moves
Layers rise one by one with a small overshoot. A dotted route draws across the top.

## How the example tells a story in this look
Idea: A museum relief map. The higher the rocket, the further its shadow slides from it, so the viewer reads height without one number.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Island in five card bands left of centre, rocket lying on the pad ring, tag launch pad | Bands rise one by one, the rocket is placed last | Slow 2 % push from above |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | The same card cut open: strips of soil below, rocket standing, pile of ten strips at the right | Nine coloured strips land on one white strip, 90% above them | Side section, slow 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Island from above, round paper clouds around the pad | Clouds unroll outward, the shadow of the rocket starts to leave it, tags rocket up and gas down | Slow 2 % push |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | The island leaves to the left, open sea | Rocket points right on a dotted red route, its shadow is now a hand width away | Map scrolls left under the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Open sea | The empty stage turns and its shadow closes in on it while the shadow of the upper stage stays far | Slow 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Dark card, Earth as stacked blue rings with raised continents | The capsule follows red pins that form a full ring | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas layered shadows, or Blender with displaced planes.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Shadows must fall the same direction on every layer.
- Do not use real borders unless you have a source.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

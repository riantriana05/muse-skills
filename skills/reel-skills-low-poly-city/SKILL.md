---
name: reel-skills-low-poly-city
description: Low-poly city look for vertical (9:16) video. Faceted towers in a few flat colours, thick fog, sunset, the subject above the skyline. Good for: Cities, travel, scale, transitions. Not for: Fine detail.
---

# Low-poly city

Faceted towers in a few flat colours, thick fog, sunset, the subject above the skyline.

- **Use it when:** Cities, travel, scale, transitions.
- **Skip it when:** Fine detail.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#f39c86` | horizon and fog |
| `#9b5d7f` | mid towers |
| `#5b4477` | ground |
| `#3b2f5c` | dark faces |
| `#fff1dc` | hull |
| `#f2594b` | red |
| `#58c4d6` | oxygen windows |
| `#ffab3d` | fuel windows |

- **Type:** Trebuchet MS bold, 50 px captions, labels painted on the towers.
- **Light:** Low sun behind the skyline, violet sky fill, one warm bounce from the street. Flat normals, one tone per face.
- **Material:** Untextured facets in five building colours. Fog takes exactly the horizon colour.
- **Camera:** Eye level on the avenue, 40 degree lens; later above the cloud deck. A 2 % push runs under every beat.
- **Transition:** Hard cut on the beat; the colour of the sky carries over from scene to scene.
- **Sound:** Synth bed at 92 bpm, a chime per group of floors.

## The look (keep these in every scene, not only the first)
- Flat shading only.
- Fog colour equals the sky horizon colour.
- 5-colour palette for buildings.
- Warm key light, cool shadows.

## How it moves
Slow forward dolly through the towers; the hero element rises from behind them.

## How the example tells a story in this look
Idea: The city is the dashboard. Its windows count the fuel, its streets point at the sky.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Avenue with a dashed centre line running to the rocket, sun behind a tower | Trees pass left and right | Slow dolly forward |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Closer, two gauge towers right of the open rocket | Floors light up in cyan and orange until nine of ten are lit | Push in and slightly right |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Same street from lower down | Faceted smoke fills the avenue, every window of the city turns on | Tilts up |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | High above the city, facets of cloud | Beads of vapour show the bend, the sun sinks at the horizon | Follows the rocket |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Above a violet cloud deck | The dropped stage turns slowly and falls toward the clouds | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Faceted Earth, city lights on its night side, thin orange ring | The upper stage crosses the bright edge | Slow 2 % push |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js; Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Fog is what sells the depth, do not skip it.
- Randomise with a seed.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

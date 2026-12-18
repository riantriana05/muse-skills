---
name: reel-skills-product-spin
description: Product spin look for vertical (9:16) video. Glossy metal hero on a seamless dark backdrop, big soft key light and a faint floor reflection. Good for: Product reveals, ads, launches. Not for: Matte, shapeless objects.
---

# Product spin

Glossy metal hero on a seamless dark backdrop, big soft key light and a faint floor reflection.

- **Use it when:** Product reveals, ads, launches.
- **Skip it when:** Matte, shapeless objects.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Bright rim light in a cool colour.
- Floor reflection at 20% opacity.
- Minimal type in a thin weight.

## How it moves
Turntable rotation 360 degrees over the clip or an orbit camera. Highlights slide across the surface.

## How the example tells a story in this look
Idea: The launch as a watch commercial. The object stays calm, the light moves.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Full object on a mirror floor | A highlight walks from the fin to the nose | Orbit 50 degrees |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Waist of the rocket, sleeve open | Blue and amber volumes light up inside, 90% - fuel and oxygen | Push and orbit 20 degrees |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Full object, fins at the lower third | A blue-white flame ignites, rings of light run over the floor | Rises slowly |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Object lies on a diagonal, word sideways | Strip light runs along the whole body once | Orbit along the axis |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two parts, word lighter | The joint opens like a watch case, second flame | Slow pull back |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Black globe with steel continents, hairline ring | The upper part crosses the highlight | Orbit 15 degrees |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Blender or Three.js (environment map).
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- A bad environment map makes metal look grey. Add real highlight shapes.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

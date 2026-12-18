---
name: reel-skills-liminal-horror
description: Liminal space look for vertical (9:16) video. An empty, over-lit corridor with a vanishing point and wrong-coloured carpet; the subject tiny and far. Good for: Unease, "something is off" stories, backrooms-style hooks. Not for: Gore or real-place claims.
---

# Liminal space

An empty, over-lit corridor with a vanishing point and wrong-coloured carpet; the subject tiny and far.

- **Use it when:** Unease, "something is off" stories, backrooms-style hooks.
- **Skip it when:** Gore or real-place claims.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Yellow wallpaper, brown carpet, ceiling tiles.
- Fluorescent flat light.
- Heavy grain.

## How it moves
Very slow forward walk. One light flickers. Nothing else moves.

## How the example tells a story in this look
Idea: Somewhere this office has no exits, and somebody parked a rocket in it. The physics stays correct, which makes it worse.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Corridor with a vanishing point, rocket in the middle distance, sign ORBIT ? | Nothing happens, one panel flickers | Slow walk forward |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Standing before the open rocket, sign counts to 90 % | Two murky liquids rise without a sound | Stops |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Further back, sign GAS down, ROCKET up | Smoke crawls along the floor, the rocket leaves through a hole in the ceiling | Walks backward |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | The same corridor, the rocket now flies down it away from us, sign SIDEWAYS | It gets smaller, the corridor does not end | Follows without gaining |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Sign turns from EMPTY to LIGHTER | The stage falls on the carpet and stays there | Walks past it |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Curved corridor with a window band, Earth outside, sign 7.8 KM/S | The rocket passes the same window every 1.6 seconds | Stands still |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: three.js (kit/vendor, through kit/story-3d.js); Canvas 2D for captions and overlays (kit/story-kit.js); FFmpeg. Other ways that work: Three.js or Blender.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Silence matters more than visuals here.
- Keep to fictional spaces.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

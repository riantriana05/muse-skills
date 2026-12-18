---
name: reel-skills-retro-collage
description: Retro collage look for vertical (9:16) video. Torn newsprint, a halftone photo cut-out, tape, a stamped red circle and a wrong-sized headline. Good for: History, opinion, culture, anything vintage. Not for: Clean corporate topics.
---

# Retro collage

Torn newsprint, a halftone photo cut-out, tape, a stamped red circle and a wrong-sized headline.

- **Use it when:** History, opinion, culture, anything vintage.
- **Skip it when:** Clean corporate topics.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#e9dfc8` | newsprint |
| `#1d1a17` | ink |
| `#c8321f` | strips and stamps |
| `#d9a441` | mustard disc |
| `#4d7f7c` | second strip colour |

- **Type:** Impact strips rotated 2 to 5 degrees, Georgia page header and caption. Stamps in a ring with worn edges.
- **Light:** Flat copy-stand light. Cut-outs drop a hard 6 px shadow.
- **Material:** Photos are 5 px halftone in black only, cut with a 10 px white border. Newsprint has columns of invented text too small to read and a brown cast that changes per page.
- **Camera:** Locked. Only the pieces move, at 8 pictures per second.
- **Transition:** Hard cut on the beat to the next page.
- **Sound:** Lo-fi bed at 112 bpm, thud for each strip, heavier thump for stamps.

## The look (keep these in every scene, not only the first)
- Newsprint texture, desaturated base.
- Photos are halftoned and cut out with a white border.
- Impact headline and a serif caption.
- Tape and stamp for accent.

## How it moves
Pieces slap onto the canvas one at a time with a 1-frame flash. Hold each state for 6 or more frames. The camera never moves.

## How the example tells a story in this look
Idea: The launch as it would run through one day of a newspaper: news, engineering, extra edition, sports, lost and found, and the front page again.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Header THE DAILY ORBIT, rocket cut-out before a mustard disc | HOW? slaps on, a pointing hand slides in, an ORBIT? stamp lands | Locked, 1-frame flash per slap |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Header ENGINEERING PAGE, rocket taped at the nose and opened | Tank photos darken as they fill, strips 90%, FUEL and + OXYGEN land, stamp HEAVY | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Header EXTRA! EXTRA!, row of smoke cut-outs along the bottom | GAS DOWN! slaps left, ROCKET UP! slaps right as the rocket climbs | Locked, 6 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Header SPORTS: RACING, tinted green | Ghost prints of the rocket show the bend, SIDEWAYS! slaps across, the hand points right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Header LOST AND FOUND | DROP IT!, the two halves separate and LIGHTER = FASTER lands over the empty one | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | THE DAILY ORBIT again, halftone Earth in the middle | 7.8 KM/S strip, capsule on a red dashed ring, stamp ARRIVED | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas halftone and torn-edge paths.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Use public-domain or original images. Never real people without rights.
- Do not tween pieces smoothly.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

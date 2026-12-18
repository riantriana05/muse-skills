# Retro collage

Torn newsprint, a halftone photo cut-out, tape, a stamped red circle and a wrong-sized headline.

[![Storyboard of the rocket story in the Retro collage look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/retro-collage.mp4)

**[Watch the 24 second example](../../../showcase/rocket/retro-collage.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Paper, print & hand |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Canvas halftone and torn-edge paths |
| Cost | free, local |

**Use it when:** History, opinion, culture, anything vintage.
**Skip it when:** Clean corporate topics.

## The idea

The launch as it would run through one day of a newspaper: news, engineering, extra edition, sports, lost and found, and the front page again.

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

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Header THE DAILY ORBIT, rocket cut-out before a mustard disc | HOW? slaps on, a pointing hand slides in, an ORBIT? stamp lands | Locked, 1-frame flash per slap |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Header ENGINEERING PAGE, rocket taped at the nose and opened | Tank photos darken as they fill, strips 90%, FUEL and + OXYGEN land, stamp HEAVY | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Header EXTRA! EXTRA!, row of smoke cut-outs along the bottom | GAS DOWN! slaps left, ROCKET UP! slaps right as the rocket climbs | Locked, 6 px shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Header SPORTS: RACING, tinted green | Ghost prints of the rocket show the bend, SIDEWAYS! slaps across, the hand points right | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Header LOST AND FOUND | DROP IT!, the two halves separate and LIGHTER = FASTER lands over the empty one | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | THE DAILY ORBIT again, halftone Earth in the middle | 7.8 KM/S strip, capsule on a red dashed ring, stamp ARRIVED | Locked |

## The look, as rules

- Newsprint texture, desaturated base.
- Photos are halftoned and cut out with a white border.
- Impact headline and a serif caption.
- Tape and stamp for accent.

## How it moves

Pieces slap onto the canvas one at a time with a 1-frame flash. Hold each state for 6 or more frames. The camera never moves.

## Pitfalls

- Use public-domain or original images. Never real people without rights.
- Do not tween pieces smoothly.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=paper-and-print/retro-collage&play`
- **Render it again:** `node scripts/render-story.mjs retro-collage --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Retro collage* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Retro collage" look from reel-skills.
Read styles/paper-and-print/retro-collage/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The launch as it would run through one day of a newspaper: news, engineering, extra edition, sports, lost and found, and the front page again. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #e9dfc8 newsprint, #1d1a17 ink, #c8321f strips and stamps, #d9a441 mustard disc, #4d7f7c second strip colour.
Type: Impact strips rotated 2 to 5 degrees, Georgia page header and caption. Stamps in a ring with worn edges.
Light: Flat copy-stand light. Cut-outs drop a hard 6 px shadow.
Material: Photos are 5 px halftone in black only, cut with a 10 px white border. Newsprint has columns of invented text too small to read and a brown cast that changes per page.
Camera: Locked. Only the pieces move, at 8 pictures per second.
Transition: Hard cut on the beat to the next page.
Sound: Lo-fi bed at 112 bpm, thud for each strip, heavier thump for stamps.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- mg-styles-15 collage

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

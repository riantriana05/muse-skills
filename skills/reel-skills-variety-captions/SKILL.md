---
name: reel-skills-variety-captions
description: Variety-show captions look for vertical (9:16) video. Huge rounded text with layered outlines, stickers, bursts and a sound-effect word. Good for: Reactions, comedy, anything where the caption IS the content. Not for: Serious or premium topics.
---

# Variety-show captions

Huge rounded text with layered outlines, stickers, bursts and a sound-effect word.

- **Use it when:** Reactions, comedy, anything where the caption IS the content.
- **Skip it when:** Serious or premium topics.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

## Art direction
| Colour | Use |
|---|---|
| `#ff7ac0` | question pink |
| `#ffd97a` | full yellow |
| `#ffab8f` | ignition coral |
| `#9fd2ff` | sky blue |
| `#e2d6ff` | lilac |
| `#3a2358` | inner outline |

- **Type:** Arial Rounded / Arial Black. Fill, 10 px dark outline, 20 px white outline, soft shadow. The key word gets a two-tone gradient.
- **Light:** None. Pastel field with a moving polka dot.
- **Material:** Sticker look: white border on rocket, Earth and words.
- **Camera:** Locked; words wiggle by 2 degrees.
- **Transition:** Hard cut with a four-frame burst.
- **Sound:** Pulse bed at 128 bpm, boing or pop on every phrase.

## The look (keep these in every scene, not only the first)
- Outline in two layers (dark inner, white outer).
- Gradient fill on the main word.
- Pastel dotted background.

## How it moves
Captions pop in with an overshoot, wiggle 2 degrees, and are replaced on the next phrase. Bursts flash for 4 frames.

## How the example tells a story in this look
Idea: A Japanese variety show editor cuts a space documentary. The subtitle is the loudest thing on screen and it is always on the side of the rocket.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Pink dots, rocket with a small worried face | ORBIT?? bounces in, question marks pop on both sides | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Yellow dots, open rocket | 90% swells with the tanks, FULL!! lands when they are full | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Coral burst rays | WHOOOSH!! stretches across the top, round clouds jump out | Shake 6 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Blue dots | The rocket leans and so does the word LEEEAN~, hearts mark the path, a triple arrow points right | Dots scroll left |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Lilac dots | POP! at the joint, the lower stage drifts with a small so light~ next to the other | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Mint dots, Earth with blushing cheeks | The capsule circles in a ring of hearts, YAY! bounces | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; Canvas or CSS text-stroke layers.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Do not stack more than two caption groups at once.
- Stay out of the platform UI zones.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

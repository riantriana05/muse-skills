# Cartoon explainer

Thick black outlines, a face on the subject, bouncy sky, speech bubble.

[![Storyboard of the rocket story in the Cartoon explainer look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/cartoon-explainer.mp4)

**[Watch the 24 second example](../../../showcase/rocket/cartoon-explainer.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · SVG or Canvas |
| Cost | free, local |

**Use it when:** Kids, finance for beginners, lighthearted topics.
**Skip it when:** Serious or premium subjects.

## The idea

The rocket tells its own story. The window is an eye, the hull below it has a mouth, and the dropped tank gets one sad last look.

## Art direction

| Colour | Use |
|---|---|
| `#2fa4ff` | sky |
| `#6fcf5a` | hills |
| `#ff4d42` | nose, fins |
| `#ffd23f` | sun, stars, key words |
| `#1b1b24` | outline |
| `#4a3f9a` | high sky |

- **Type:** Comic Sans MS bold with a 9 px dark outline. Bubbles are white ovals with a tail at the speaker.
- **Light:** No light source, one darker band on the right side of every body.
- **Material:** Flat fills inside a 9 px outline that is the same weight on every object, near or far.
- **Camera:** Locked, squash and stretch does the work.
- **Transition:** Horizontal blinds in the next sky colour, 0.4 s.
- **Sound:** Pulse bed at 118 bpm, boings for bubbles, pop for faces.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Green hill, sun and one cloud, rocket in the middle | It blinks, looks up and asks Orbit? | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Orange sky, red fuel pump with a hose to the hull | Cheeks fill with the tanks, So full!, red 90% | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Hill with round clouds bursting left and right | Eye wide open, mouth round, WAAAH!, body stretches 8% on lift-off | Shake 8 px |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Dusk gradient, stars, two clouds | Speed lines, rocket leans over, Wheee! | Clouds pass to the left |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Night blue | The lower part wears a sad face and says Bye!, the eye looks back at it | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth with a face in the centre, dotted ring | The capsule circles, I made it! points at it, the Earth smiles after it | Locked |

## The look, as rules

- 9 px outline everywhere.
- Eyes are big, pupils track the action.
- Saturated sky gradient.

## How it moves

Squash and stretch on every entrance. Blink every 2 to 4 s. Bubbles pop in with a 4-frame scale overshoot.

## Pitfalls

- If outlines are different widths it looks broken.
- Keep faces simple.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/cartoon-explainer&play`
- **Render it again:** `node scripts/render-story.mjs cartoon-explainer --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Cartoon explainer* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Cartoon explainer" look from reel-skills.
Read styles/flat-and-sticker/cartoon-explainer/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The rocket tells its own story. The window is an eye, the hull below it has a mouth, and the dropped tank gets one sad last look. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #2fa4ff sky, #6fcf5a hills, #ff4d42 nose, fins, #ffd23f sun, stars, key words, #1b1b24 outline, #4a3f9a high sky.
Type: Comic Sans MS bold with a 9 px dark outline. Bubbles are white ovals with a tail at the speaker.
Light: No light source, one darker band on the right side of every body.
Material: Flat fills inside a 9 px outline that is the same weight on every object, near or far.
Camera: Locked, squash and stretch does the work.
Transition: Horizontal blinds in the next sky colour, 0.4 s.
Sound: Pulse bed at 118 bpm, boings for bubbles, pop for faces.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai cartoon entries
- ClaudeAnimationBase
- its-applied-ai.com/r/styles #7 "Cartoon Explainer" (Claude Animation Base, https://github.com/JohnHeibel/ClaudeAnimationBase)

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

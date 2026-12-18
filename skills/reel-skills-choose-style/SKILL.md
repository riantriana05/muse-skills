---
name: reel-skills-choose-style
description: Pick a video look from the reel-skills catalogue. Use when the user wants a vertical video but has not chosen a style, asks "what style should this be", or gives a topic and wants options. Asks up to four questions, then shows three candidates with their storyboards.
---

# Choose a style

Do not guess a style and start building. Ask, shortlist, show, then build.

## Step 1: four questions (ask only what the user has not already said)
1. **What is the video about?** Numbers and trends, how something works, a story, a product or tool, an opinion, a feeling.
2. **What tone?** Serious, warm, playful, nostalgic, premium, eerie.
3. **Is there a voice?** Voice-over with word times, music only, or silent.
4. **Where does it run?** Every example here renders on a normal laptop with Chrome and ffmpeg. 3D looks are slower without a graphics card.

## Step 2: shortlist from this table

| If the video is about | Try, in this order |
|---|---|
| A price, rate or trend over time | `line-graph`, `bar-race`, `stat-reveal` |
| A big number or a comparison | `stat-reveal`, `versus`, `data-3d` |
| A sequence of events, a history | `timeline-rail`, `retro-collage`, `vox-editorial` |
| A route, a journey, a place | `map-route`, `paper-relief-map`, `terrain-flyover`, `low-poly-city` |
| How a machine works inside | `cutaway-xray`, `blueprint`, `hero-object-doc`, `pixel-science-3d` |
| How a system or process works | `isometric-2-5d`, `process-3d-host`, `miniature-room`, `shape-morph` |
| A formula, a proof, randomness | `math-manim`, `chalkboard`, `probability-physics` |
| A story with characters | `cartoon-3d`, `claymation`, `billboard-2-5d`, `stickman`, `cartoon-explainer` |
| A quick funny explainer | `boil-line`, `sticker-explainer`, `tool-reel-host`, `variety-captions`, `stickman` |
| A list of tools or products | `tool-reel-host`, `sticker-explainer`, `ui-launch`, `flat-vector` |
| One physical product | `product-spin`, `hero-object-doc`, `glossy-space` |
| A mystery, an investigation, an accident | `case-file-moody`, `liminal-horror`, `landing-replay` |
| Nostalgia, games, old tech | `ps1-lowpoly`, `pixel-16bit`, `synthwave-vhs`, `ps2-y2k`, `crt-matrix`, `pixel-diorama` |
| A game-world story for a young audience | `game-story-shorts`, `roblox-blocky`, `lego-brick` |
| Code or software | `code-live-split`, `ascii-art`, `cyber-hud`, `ui-launch` |
| A quote or a statement | `kinetic-quote`, `kinetic-black`, `glitch-cut` |
| A brand moment or an intro | `logo-reveal`, `liquid-motion`, `aurora-glass`, `glow-particles` |
| Culture, craft, an essay | `cut-paper`, `ink-zine`, `collage-annotated`, `single-line-art`, `dot-matrix-art` |
| Music or rhythm | `audio-viz`, `bauhaus-beat`, `synthwave-vhs` |
| A city, night life, atmosphere | `city-night-glow`, `low-poly-city`, `liminal-horror` |

Then filter:
- **No voice and no music:** avoid `audio-viz`, `bauhaus-beat`, `kinetic-black`, `kinetic-quote`, `variety-captions`. They live on sound or speech.
- **A serious subject:** avoid `variety-captions`, `cartoon-explainer`, `stickman`, `glitch-cut`, `roblox-blocky`.
- **No graphics card:** 2D looks first. 3D looks work with the software renderer, but a 24 second video can take many minutes.

## Step 3: show three
Show the storyboard of each candidate (`storyboard.jpg` in its folder) with one line on why it fits and one honest line on its risk, taken from "Skip it when" and the pitfalls. Say whether the pack is *shipped* (the author published videos in it), *showcase* (rendered in the repo only) or *inferred* (method worked out from reference reels).

In the repo, `npm run play` opens a page that plays several styles side by side.

## Step 4: build
When the user has picked, load the `SKILL.md` of that pack, then `reel-skills-house-rules` and `reel-skills-qa-gate`, and follow them.

Rule of thumb: pick the cheapest style that still serves the idea. Cut paper, kinetic type and flat vector take an afternoon; a lit 3D scene takes a day.

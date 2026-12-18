# Tool reel with a host

A creator's tool roundup: numbered cards with hard shadows, a progress bar, karaoke captions and a robot host who reacts to every card.

[![Storyboard of the rocket story in the Tool reel with a host look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/tool-reel-host.mp4)

**[Watch the 24 second example](../../../showcase/rocket/tool-reel-host.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | Flat, sticker & explainer |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · Remotion · kits/mascot-puppet for a rig with per-frame lip-sync |
| Cost | free, local |

**Use it when:** Listicles, tool roundups and product picks where a face adds personality and every item deserves its own card.
**Skip it when:** One long argument with no items, or a serious subject where a cartoon host would undercut the message.

## The idea

The roundup as a game show: six tools are six rounds, the progress bar counts them and a robot host reacts to each one. The rocket's whole journey becomes a toolbox: ask, fuel, push, lean, drop, fall.

## Art direction

| Colour | Use |
|---|---|
| `#1d2433` | ink: outlines, hard shadows, header band and caption box |
| `#fff9ec` | paper: the card face and the host's head |
| `#ffd166` | yellow: the first round, tags, the host's hands and key words |
| `#2ec4b6` | teal: the second round and the host's body |
| `#ff6b5e` | coral: the third round, the rocket's nose and fins |
| `#4d8bff` | blue: the fourth round and the rocket's band |
| `#8a6bf0` | purple: the fifth round |
| `#5dd68a` | green: the sixth round and the land on the Earth |

- **Type:** Arial Black for everything: 38 px card titles, 29 px regular 'does' line, 44 px karaoke captions on an ink box with the spoken words in yellow.
- **Light:** None. Flat colour with a hard 12 px ink shadow under every card, a 28 % ink ellipse under the host.
- **Material:** Paper cards with a 6 px ink outline on a flat colour field; a drifting plus-sign pattern above the horizon line and a darker floor below it where the host hovers.
- **Camera:** Locked. A 2 % push runs under every beat. The cards slide sideways at every cut and the host and bar do not move with them.
- **Transition:** A 0.3 s slide to the next card; the colour field changes with it.
- **Sound:** Chiptune bed at 112 bpm, a pop for every key word, a whoosh at every card change, a coin when a tool lands and a chime at the end.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Card 1 on a yellow field: the rocket on its pad under drifting clouds, a yellow question mark pops beside it, the host points at the card | Card pops in, the question mark bounces in at 0.9 s, the START HERE tag lands at 0.7 s | Locked, 2 % push |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Card 2 on a teal field: the rocket opens, both tanks fill, a 90% counter sits beside it with oxygen and fuel as legend, the host cheers with both arms up | The hull opens from 0.25 s to 0.75 s, the tanks fill from 0.5 s to 2.4 s while the number counts to 90 | Locked, 2 % push |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Card 3 on a coral field: the rocket leaves a pad in a cloud of smoke, a coral arrow goes down and a teal arrow goes up, the host is startled with arms out | Ignition at 0.35 s, lift-off at 0.9 s, the card shakes while the engine burns | Locked, 2 % push, card shake |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Card 4 on a blue field: the sky darkens as the rocket follows a dotted arc, a yellow SIDEWAYS chip appears, the host points sideways and leans | The rocket tilts along the arc from 0.3 s to 3.4 s, the chip pops in at 1.4 s | Locked, 2 % push |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Card 5 on a purple field in space: the lower stage falls away with a coral EMPTY chip while the upper stage lights its own engine and pulls ahead, the host shrugs | Separation at 1.2 s, the upper engine at 2.0 s, the EMPTY chip at 1.5 s | Locked, 2 % push |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Card 6 on a green field: the Earth with a dotted orbit ring and the upper stage going around it, a yellow 7.8 km/s chip, the host waves and says comment ORBIT | The speed counter runs to 7.8, the stage coasts along the ring, the last half second holds | Locked, 2 % push |

## The look, as rules

- One tool per card, numbered, with a one-line 'does' or 'costs' under the title.
- The progress bar and the host stay put while the cards change.
- The host takes at most a quarter of the width and never covers a caption.
- Captions are karaoke: words light up as they are said, spoken words stay on screen.

## How it moves

Each card pops in at 0.9 scale with a small overshoot and the screen slides to the next one. The host hops once at every new card, then settles into a breathing idle, blinks every 3.3 s and opens its mouth while a word is being said.

## Pitfalls

- Do not let the host's speech bubble repeat the caption word for word; it reacts, it does not read.
- Keep every card to one idea. Two tools on one card makes the progress bar lie.
- The call to action in the last bubble is a placeholder: replace the keyword with your own.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=flat-and-sticker/tool-reel-host&play`
- **Render it again:** `node scripts/render-story.mjs tool-reel-host --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Tool reel with a host* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Tool reel with a host" look from reel-skills.
Read styles/flat-and-sticker/tool-reel-host/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The roundup as a game show: six tools are six rounds, the progress bar counts them and a robot host reacts to each one. The rocket's whole journey becomes a toolbox: ask, fuel, push, lean, drop, fall. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #1d2433 ink: outlines, hard shadows, header band and caption box, #fff9ec paper: the card face and the host's head, #ffd166 yellow: the first round, tags, the host's hands and key words, #2ec4b6 teal: the second round and the host's body, #ff6b5e coral: the third round, the rocket's nose and fins, #4d8bff blue: the fourth round and the rocket's band, #8a6bf0 purple: the fifth round, #5dd68a green: the sixth round and the land on the Earth.
Type: Arial Black for everything: 38 px card titles, 29 px regular 'does' line, 44 px karaoke captions on an ink box with the spoken words in yellow.
Light: None. Flat colour with a hard 12 px ink shadow under every card, a 28 % ink ellipse under the host.
Material: Paper cards with a 6 px ink outline on a flat colour field; a drifting plus-sign pattern above the horizon line and a darker floor below it where the host hovers.
Camera: Locked. A 2 % push runs under every beat. The cards slide sideways at every cut and the host and bar do not move with them.
Transition: A 0.3 s slide to the next card; the colour field changes with it.
Sound: Chiptune bed at 112 bpm, a pop for every key word, a whoosh at every card change, a coin when a tool lands and a chime at the end.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Also in this look

- [studies/tool-reel-host](../../../studies/tool-reel-host/): a separate motion study, a tool listicle with a rigged dummy host. [Video](../../../studies/videos/tool-reel-host.mp4)

## Sources

- The common creator format of numbered tool cards, a host in the corner, a progress bar, karaoke captions and a comment-a-keyword call to action, drawn here with an original dummy host.

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

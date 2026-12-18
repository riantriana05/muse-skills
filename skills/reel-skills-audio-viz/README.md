# Audio visualiser

Radial spectrum bars around a centre disc, a mirrored waveform and a beat counter.

[![Storyboard of the rocket story in the Audio visualiser look: pad, tanks, lift-off, turn, staging, orbit](storyboard.jpg)](../../../showcase/rocket/audio-viz.mp4)

**[Watch the 24 second example](../../../showcase/rocket/audio-viz.mp4)** (with sound) · [the code that draws it](story.js) · [the script every style follows](../../../story/rocket.js)

| | |
|---|---|
| Family | UI, type & abstract |
| Status | **showcase**. The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet. |
| The example runs on | Canvas 2D (kit/story-kit.js) · FFmpeg |
| You could also build it with | HyperFrames · FFT from the real audio file |
| Cost | free, local |

**Use it when:** Music, podcasts, voice-led clips.
**Skip it when:** Silent content.

## The idea

The soundtrack flies the rocket. What you hear is the same data as what you see.

## Art direction

| Colour | Use |
|---|---|
| `#07071a` | background |
| `#ff5fa2` | low tones |
| `#ffd23f` | middle |
| `#5cd6ff` | high tones |
| `#f4f2ff` | rocket |

- **Type:** Consolas for the beat counter and labels, Segoe UI Black captions.
- **Light:** Bars glow by 14 px. The inner disc is lit by the level of the sound.
- **Material:** Round-capped bars of 8 px, hue by angle; one oscilloscope line under the ring.
- **Camera:** Locked; the ring scales by 3% with the bass.
- **Transition:** Cut on the beat.
- **Sound:** Pulse bed at 120 bpm. Analysed with an FFT at 30 frames per second, smoothed over three frames and stored in spectrum.js.

## Storyboard

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Ring with the rocket in its centre, beat counter at the top | Bars wake up with the first bass note, a yellow ? lands | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same ring as a gauge | Only bars up to 90% are lit: cyan for oxygen, orange for fuel | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Ring above, flat row of bars below | The low tones shoot down as exhaust, the ring lifts | Ring rises with the level |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Ring as a compass | The loudest bars wander from top to the right with the rocket | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two half rings | The lower half falls and goes grey, the upper one keeps the colours | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth in the centre, ring as orbit | The capsule runs round, bars rise where it passes | Locked |

## The look, as rules

- Drive the bars with the FFT of the final soundtrack, smoothed over 3 frames. Never with random numbers.
- Give the ring a job: here it is gauge, engine, compass, joint and orbit.
- Hue shifts around the circle, round caps, glow.
- Beat counter in a monospace face.
- Rebuild the spectrum file after every change to the sound (npm run spectrum).

## How it moves

Bars are driven by the FFT of the actual audio, smoothed over 3 frames.

## Pitfalls

- Never fake the audio data. Read it from the file.

## Use it

- **Play it live:** `npm run play`, then open `http://localhost:4173/showcase/player.html?pack=ui-type-abstract/audio-viz&play`
- **Render it again:** `node scripts/render-story.mjs audio-viz --stills --video`
- **With an agent:** install the pack ([how](../../../docs/install-agents.md)) and ask for a video in the *Audio visualiser* look, or paste this:

```text
Make a vertical video (9:16, 30 fps) about <TOPIC> in the "Audio visualiser" look from reel-skills.
Read styles/ui-type-abstract/audio-viz/SKILL.md and story.js first and reuse their drawing functions.
The example's idea: The soundtrack flies the rocket. What you hear is the same data as what you see. Find the version of that idea that fits <TOPIC>; do not put the rocket in unless the topic is rockets.
Palette: #07071a background, #ff5fa2 low tones, #ffd23f middle, #5cd6ff high tones, #f4f2ff rocket.
Type: Consolas for the beat counter and labels, Segoe UI Black captions.
Light: Bars glow by 14 px. The inner disc is lit by the level of the sound.
Material: Round-capped bars of 8 px, hue by angle; one oscilloscope line under the ring.
Camera: Locked; the ring scales by 3% with the bass.
Transition: Cut on the beat.
Sound: Pulse bed at 120 bpm. Analysed with an FFT at 30 frames per second, smoothed over three frames and stored in spectrum.js.
Write a six-line storyboard (shot, action, camera) and show it to me before you write code. Then render one still per scene, look at every still, fix what is wrong, and only then render the video.
```

## Sources

- its-applied-ai: audio viz

<sub>Generated from `pack.json` by `npm run build`. Edit `pack.json` or `story.js`, not this file.</sub>

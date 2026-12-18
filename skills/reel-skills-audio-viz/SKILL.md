---
name: reel-skills-audio-viz
description: Audio visualiser look for vertical (9:16) video. Radial spectrum bars around a centre disc, a mirrored waveform and a beat counter. Good for: Music, podcasts, voice-led clips. Not for: Silent content.
---

# Audio visualiser

Radial spectrum bars around a centre disc, a mirrored waveform and a beat counter.

- **Use it when:** Music, podcasts, voice-led clips.
- **Skip it when:** Silent content.

## Files in this folder
- `storyboard.jpg` and `preview.png`: the finished look, six scenes of one example story. Look at both before you plan.
- `story.js`: the code of that example. It is the recipe: palette, textures, drawing functions, staging, caption style, sound.
- `pack.json`: the same facts as this file, as data.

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

## The look (keep these in every scene, not only the first)
- Drive the bars with the FFT of the final soundtrack, smoothed over 3 frames. Never with random numbers.
- Give the ring a job: here it is gauge, engine, compass, joint and orbit.
- Hue shifts around the circle, round caps, glow.
- Beat counter in a monospace face.
- Rebuild the spectrum file after every change to the sound (npm run spectrum).

## How it moves
Bars are driven by the FFT of the actual audio, smoothed over 3 frames.

## How the example tells a story in this look
Idea: The soundtrack flies the rocket. What you hear is the same data as what you see.

| # | Beat | Shot | Action | Camera |
|---|---|---|---|---|
| 1 | **On the pad**<br>"How does a rocket reach orbit?" | Ring with the rocket in its centre, beat counter at the top | Bars wake up with the first bass note, a yellow ? lands | Locked |
| 2 | **Inside the tanks**<br>"About 90% of its weight is fuel and oxygen." | Same ring as a gauge | Only bars up to 90% are lit: cyan for oxygen, orange for fuel | Locked |
| 3 | **Lift-off**<br>"Gas blasts down, so the rocket goes up." | Ring above, flat row of bars below | The low tones shoot down as exhaust, the ring lifts | Ring rises with the level |
| 4 | **The gravity turn**<br>"Then it tips over, to race sideways." | Ring as a compass | The loudest bars wander from top to the right with the rocket | Locked |
| 5 | **Staging**<br>"Tank empty? Drop it. Lighter is faster." | Two half rings | The lower half falls and goes grey, the upper one keeps the colours | Locked |
| 6 | **Orbit**<br>"At 7.8 km/s, it falls around the Earth." | Earth in the centre, ring as orbit | The capsule runs round, bars rise where it passes | Locked |

Take the method from it, not the subject: one idea per scene, one thing that changes on screen while the line is read, and a picture that could only exist in this look. Do not put a rocket in a video that is not about rockets.

## Build it
1. Write the script and time it on a real voice or a word list. One sentence per scene.
2. Write a storyboard with shot, action and camera for each scene, like the table above. Show it to the user.
3. Copy `reel-skills-kit/` into the project (it holds the runtime, the renderer and a working template) and follow `reel-skills-kit/template/README.md`. Reuse the drawing functions from `story.js`. The example runs on: Canvas 2D (kit/story-kit.js); FFmpeg. Other ways that work: HyperFrames; FFT from the real audio file.
4. Render one still per scene and look at each one at full size. Compare with `storyboard.jpg`. Fix before you render the video.
5. Run the QA gate (skill `reel-skills-qa-gate`) and the house rules (skill `reel-skills-house-rules`) before you call it done.

## Pitfalls
- Never fake the audio data. Read it from the file.

## Status
showcase: The rocket story is rendered in this repo, with sound. Nobody has reported a published video in this look yet.

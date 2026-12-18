---
name: reel-skills-house-rules
description: Baseline rules for any vertical short video (Reels, Shorts, TikTok): format, safe area, captions, audio level, deterministic rendering, facts and assets. Read first, before any reel-skills style pack.
---

# House rules

These apply to every style pack. A pack decides how the video looks; these rules decide whether it is shippable.

## Format
- 1080 × 1920, 30 fps, H.264, yuv420p, AAC audio. If your tool defaults to 1920 × 1080, change it before building anything.
- Length: hook in the first 2 seconds. Most explainers work at 30 to 45 s; stay under 90 s.
- First frame must already look like the finished video (it becomes the cover and the autoplay frame).
- Hold the last frame for 0.5 s so the loop does not feel cut.

## Safe area
Platform UI covers the edges. Keep every caption, face and key number inside:
- top 14% clear (about 270 px)
- bottom 20% clear (about 380 px)
- 60 px side margins

Backgrounds and decoration may bleed. Information may not.

## Text
- Captions at 56 px or larger, maximum two lines, 3 to 6 words at a time.
- Contrast 4.5:1 or better. Add a solid or dark-translucent backing when text sits on busy art.
- Never put the meaning only in the audio or only in the text. Say it and show it.
- No flashing faster than 3 times per second.

## Audio
- Voice about -14 LUFS integrated, true peak -1 dBTP or lower.
- Music sits 15 to 18 dB under the voice, ducked while the voice speaks.
- Cut breaths and dead air longer than 0.4 s before you build the picture; timing is built on the voice, not the other way round.

## Determinism
- Every animated value is a function of the timeline time `t`. No wall clock, no `requestAnimationFrame` state, no unseeded randomness.
- Seed every random generator. Rendering twice must give identical frames.
- Wait for fonts and images to load before the first captured frame.

## Facts
- Any number shown as fact (price, count, date, percentage) needs a source and a check date in the project notes.
- Reconstructions, simulations and sample data must say so on screen or in the caption.

## Assets
- Original or properly licensed only. No real people, no real brands or logos you do not own, no assets ripped from games or films.
- Keep a list of every external asset with its licence next to the project.
- Do not clone a living artist's recognisable style by name.

## Workflow
1. Script and voice first. Get word timestamps.
2. Write a storyboard: shot, action and camera for every scene. Render one still per scene and get approval.
3. Build, look at stills again, then render.
4. Run the QA gate (`reel-skills-qa-gate`).
5. Write what went wrong into `reel-skills-failure-log`.

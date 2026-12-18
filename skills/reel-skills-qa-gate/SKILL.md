---
name: reel-skills-qa-gate
description: Final check before a vertical video is called done. Runs an automatic probe (format, loudness, frozen picture, black frames) and a short manual checklist (safe area, clipped text, facts, first and last frame). Use after rendering, before showing or posting.
---

# QA gate

Two halves. Run both. Report results honestly: if something fails, say so and show the output.

## 1. Automatic

```bash
node scripts/qa-video.mjs out/my-video.mp4 --sheet out/my-video-sheet.jpg
```

When reel-skills is installed as skills, the script is at `<skills-dir>/reel-skills-kit/scripts/qa-video.mjs`.

It expects 1080 x 1920; pass `--size 720x1280` for a smaller draft. It checks resolution, frame rate, codec, duration, integrated loudness, true peak, frozen picture and black frames. Needs `ffmpeg` and `ffprobe` on PATH. It exits 1 on any FAIL. WARN means a person must decide.

Open the contact sheet it writes and actually look at it.

## 2. Manual (look at the sheet and play it once with sound)

| Check | Pass when |
|---|---|
| First frame | Already looks like the finished video, hook readable |
| Safe area | No text, face or number in the top 14%, bottom 20% or 60 px sides |
| Text | Nothing clipped, nothing under 56 px for captions, contrast ok |
| Sync | Words and visuals land together; no drift near the end |
| Facts | Every number on screen has a source and date in the notes |
| Style | Same palette, type and motion rules in the last scene as in the first |
| Motion | Something meaningful moves every 1 to 2 s; stills are intentional |
| Audio | Voice is clear, music ducks, no clicks at cuts |
| Last frame | Holds 0.5 s, call to action not under platform UI |
| Assets | Every external asset has a licence in the notes |

## Report format

```
QA gate: video-name.mp4
automatic: 8 pass, 1 warn (frozen picture 2.1 s at 0:31, intentional hold)
manual:    10 pass
verdict:   ship
```

If any line fails, fix it and run the gate again. Do not say "done" on a partial run.

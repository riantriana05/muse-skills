---
name: reel-skills-host-corner
description: A small mascot or host character in the corner of the frame that idles, reacts and talks, layered over any style pack. Use for listicles, tool roundups and commentary where a face adds personality. Characters must be original or dummy.
---

# Host in the corner

A tiny recurring character in one corner. It carries personality so the main frame can stay clean.

## Placement
- Width 20 to 26% of the frame, anchored bottom-left or bottom-right.
- Keep it above the bottom 20% safe zone; it never overlaps captions or the call to action.
- Mirror to the other side if the style puts key content there.

## Behaviour
| State | What happens |
|---|---|
| Idle | Breathing: 1.5% scale on a 2 s loop. Blink every 3 to 5 s (4 frames). |
| Talk | One mouth shape per frame, picked from the audio level or viseme timing. Three levels (closed, half, open) is enough. |
| React | On emphasis words: nod 3 degrees over 6 frames, or a small hop. Max one reaction per sentence. |
| Enter / exit | Slide 40 px with an ease-out over 10 frames; never pop. |

## Rules
- The character is original. For a dummy to start from, see `docs/RIGGING.md` and `kits/mascot-puppet` in the reel-skills repo.
- All motion is a function of timeline `t`. Mouth shape per frame comes from timing data, never from live audio.
- Check there is never more than one mouth visible in a frame.
- Do not let the host look at the camera for more than 2 s; glance at the content instead.

## Pitfalls
- Mouth flaps without a smoothing step look frantic: hold each mouth shape at least 2 frames.
- A corner host on a style with heavy outlines needs the same outline weight, or it looks pasted on.

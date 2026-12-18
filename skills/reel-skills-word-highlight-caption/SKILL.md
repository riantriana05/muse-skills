---
name: reel-skills-word-highlight-caption
description: Karaoke-style captions that highlight the spoken word, built from word timestamps. Use for any vertical video with a voice-over. Includes a tested helper (kit/word-captions.js) that groups words into chunks and returns what to draw at time t.
---

# Word-highlight captions

Active word bright, upcoming words grey, three to six words per line. Works with every style pack.

## Input
Word timestamps in seconds:

```json
[{ "word": "Rockets", "start": 0.00, "end": 0.50 }, { "word": "are", "start": 0.50, "end": 0.70 }]
```

Get them from your TTS (many return per-word or per-character alignment) or from a speech-to-text pass with word timestamps. Do not hand-type timings.

## Helper (tested)
`kit/word-captions.js` exposes `FBCaptions`:

```js
const chunks = FBCaptions.chunk(words, { maxWords: 5, maxChars: 28, maxGap: 0.6 });
const s = FBCaptions.stateAt(chunks, t);       // null, or { chunk, words, active, progress }
const colour = FBCaptions.styleFor(i, s.active); // '#fff' for spoken/current, '#8a8a8a' for upcoming
```

- A chunk ends at a sentence end, a gap over `maxGap`, or the word/char limit.
- After the last word the chunk holds for 0.25 s, then `stateAt` returns `null`.
- `node tests/word-captions.test.mjs` runs the unit tests.

## Look rules
- 56 to 72 px, heavy weight, centred, lower third but above the bottom 20% safe zone.
- Active word: white, optionally 1.06x scale for 4 frames. Upcoming: `#8a8a8a`. Past words in the chunk: white.
- Dark translucent pill or a thick outline behind text when the art is busy.
- Maximum two lines. Break lines by phrase, not by character count only.
- Keyword in the accent colour is allowed once per chunk.

## Pitfalls
- Timestamps from a different take than the one in the video: regenerate, do not shift.
- Punctuation-only tokens (a lone dash) create empty highlights; strip them first.
- Do not animate each letter on phones; it reads as noise.

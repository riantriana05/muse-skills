# PERFORMANCE (render time is predictable; measure it, log it, keep it separate from agent time)

## 1. Know the backend before anything else
- `00-setup/setup.sh` writes `.gl-flag` and `.render-bench`. On macOS the flag must be `angle` (Metal GPU).
  `swangle` means CPU software rendering: 5-20x slower. If a Mac ends up on `swangle`, stop and report it.
- Always pass `--gl=$(cat .gl-flag)` (run from the pack root) or `--gl=$(cat ../.gl-flag)` (from `engine/`).

## 2. Resolution tiers (one composition, three scales)
The composition is designed at 720x1280. Pick the tier with `--scale`:
| Tier | Flag | Output | Use |
|---|---|---|---|
| check | `--scale=0.4` stills | 288x512 | layout, staging, contact sheets |
| draft | `--scale=1` | 720x1280 | motion review, timing, user previews |
| final | `--scale=1.5` | 1080x1920 | delivery only |
Never render a full final to "see how it looks". Stills first, then a draft of the changed scenes, then one final.

## 3. Render only what changed
- Every scene is a frame range. Fixes re-render only those ranges (`--frames=a-b`), then stitch with the ffmpeg concat
  demuxer (same codec settings for every part). Keep the parts in `02-videos/<name>/parts/`.
- One bundle per code change: `npx remotion bundle src/index.ts --out-dir=<dir>` and render from the bundle dir, instead of
  letting every `render`/`still` call re-bundle. Bundles copy `public/`: delete old bundle dirs you created, watch the disk,
  set `REMOTION_TMP` to a big drive on laptops.

## 4. One render on the GPU at a time
Two renders sharing the GPU lose GL state (dark or broken frames). Wrap renders:
`python3 tools/gpu_lock.py -- npx remotion render ...`. Concurrency: start at 4 on Apple Silicon, measure with
`bash tools/bench_render.sh <Comp>`, raise only if s/frame keeps dropping. Tests: concurrency <= 3.

## 4b. Crashes and chunk size
- `Error: Page crashed!` (or "Target closed", "out of memory") during a render = a browser tab ran out of memory, usually a
  heavy scene with concurrency > 1 on a machine with little RAM or on CPU rendering. It is not a code bug if the same frames
  render fine as stills. Fix: re-render that frame range with `--concurrency=1` (keep 2+ for the light ranges), and
  bisect with short ranges only if concurrency 1 also crashes.
- Always check every part after rendering: `ffprobe -v error -count_frames -select_streams v:0 -show_entries
  stream=nb_read_frames -of csv=p=0 part.mp4` must equal the frames in its range. A part that "finishes" far faster than the
  others crashed; never concat a part that is missing or short.
- If the agent's shell has a per-command time limit, size parts from the measured s/frame so each part ends well inside it
  (parts of ~0.8 x limit / (s/frame) frames at that concurrency). A part killed by the time limit is lost; re-render it smaller.

## 5. Per-frame cost rules (what makes frames expensive)
- Paint canvas textures once (`useMemo`), not every frame. Character cards repaint per frame only because they animate;
  keep extra per-frame canvas work out of props and sets.
- Bound every cache. Reuse geometries and materials across instances.
- Shadow maps 1024-2048, not 4096. No extra full-scene render passes unless the look needs them.
- After adding a new world, character or effect: run `bash tools/bench_render.sh <Comp>` and log the s/frame. A jump of
  more than ~30% needs a reason.
- The hi-fi engine (`engine-hifi/`, post-process ink, bloom, DOF, motion blur at 4 sub-frames) costs several times more
  per frame. Use it only when the user asks for that look.

## 6. Report time honestly
Log in the ledger time log, per milestone: total wall-clock, of which rendering (from the render logs), of which agent
work (planning, writing code, checking stills). When reporting progress use measured numbers only: frames done / total and
the measured rate. This shows where time goes: on a GPU machine the agent work usually dominates, not the render.

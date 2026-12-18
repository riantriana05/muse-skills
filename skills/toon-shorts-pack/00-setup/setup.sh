#!/usr/bin/env bash
# ONE-COMMAND SETUP (the agent runs this first). Idempotent. macOS (Apple Silicon GPU via Metal) and Linux (GPU or CPU).
# Writes .gl-flag (GL backend) and .render-bench (measured seconds/frame) at the pack root.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; cd "$ROOT"
now() { python3 -c 'import time; print(time.time())'; }
echo "== env report =="; bash tools/env_report.sh > ENV-REPORT.md 2>&1 || true; head -20 ENV-REPORT.md
command -v node >/dev/null || { echo "NODE MISSING: install Node 18+ (brew install node / nvm install 22) then rerun"; exit 1; }
command -v ffmpeg >/dev/null || { echo "ffmpeg missing: brew install ffmpeg (macOS) / apt-get install -y ffmpeg"; exit 1; }
command -v python3 >/dev/null || { echo "python3 missing"; exit 1; }

echo "== python libs =="
(python3 -m pip install -q pocketsphinx numpy pillow 2>&1 || python3 -m pip install -q --break-system-packages pocketsphinx numpy pillow 2>&1) | tail -1 || true

echo "== engine deps =="; (cd engine && npm install --no-audit --no-fund --loglevel=error)
if [ "${WITH_HIFI:-0}" = "1" ]; then echo "== engine-hifi deps =="; (cd engine-hifi && npm install --no-audit --no-fund --loglevel=error); fi

echo "== SFX library (synth, no downloads) =="; python3 tools/voice/make_sfx.py sfx >/dev/null && ls sfx | wc -l

echo "== GL backend =="
# angle = hardware GPU (Metal on macOS, D3D on Windows, GL/Vulkan on Linux with a GPU). swangle = CPU software rendering.
if [ -n "${GL_FLAG:-}" ]; then GL="$GL_FLAG"
elif [ "$(uname -s)" = "Darwin" ]; then GL=angle
elif command -v nvidia-smi >/dev/null; then GL=angle
else GL=swangle; fi
cd engine
try_still() { npx remotion still Main --frame=0 --gl="$1" --scale=0.5 --log=error --timeout=240000 --output=/tmp/_setup_test.png >/dev/null 2>&1; }
S=$(now)
if ! try_still "$GL"; then
  if [ "$GL" != "swangle" ]; then echo "WARNING: still render failed with gl=$GL, falling back to swangle (CPU, much slower)"; GL=swangle; S=$(now); try_still "$GL" || { echo "still render FAILED with gl=swangle"; exit 1; }
  else echo "still render FAILED with gl=$GL"; exit 1; fi
fi
E=$(now); echo "$GL" > ../.gl-flag
echo "first still ok with --gl=$GL in $(python3 -c "print(round($E-$S,1))")s (includes bundling)"

echo "== render benchmark (Main, 720x1280 design size) =="
bench() { # $1 = last frame, $2 = scale -> seconds
  local s e; s=$(now); npx remotion render Main /tmp/_bench.mp4 --frames=0-$1 --scale=$2 --gl="$GL" --muted --log=error --timeout=240000 >/dev/null 2>&1; e=$(now); python3 -c "print($e-$s)"; }
A=$(bench 4 1); B=$(bench 24 1); C=$(bench 24 1.5)
python3 - "$A" "$B" "$C" "$GL" <<'PY' | tee ../.render-bench
import sys
a, b, c, gl = float(sys.argv[1]), float(sys.argv[2]), float(sys.argv[3]), sys.argv[4]
draft = (b - a) / 20                     # seconds/frame at 720x1280, bundling cancelled out
final = max(draft, (c - a) / 20 - 0.0)   # rough: 1080x1920 timing minus the same overhead
print(f"gl={gl}")
print(f"draft_720x1280_s_per_frame={draft:.2f}")
print(f"final_1080x1920_s_per_frame~={final:.2f}")
print(f"estimate_3min_final_minutes~={5400 * final / 60:.0f} (concurrency 1; more with --concurrency)")
PY
cd ..
if grep -q "gl=swangle" .render-bench && [ "$(uname -s)" = "Darwin" ]; then
  echo "WARNING: rendering on CPU on a Mac. Check that Chrome Headless Shell can use Metal; renders will be slow."
fi
echo "SETUP DONE. gl flag=$GL. Bench saved to .render-bench"

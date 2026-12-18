#!/usr/bin/env bash
# usage: bash tools/bench_render.sh <CompId> [engine_dir=engine] -> seconds/frame at scale 0.5, 1.0 and 1.5 (bundling cancelled out).
# Run it after adding a new world/character to see what it costs per frame.
set -e
C="$1"; ROOT="$(cd "$(dirname "$0")/.." && pwd)"; cd "${2:-$ROOT/engine}"
GL=$(cat "$ROOT/.gl-flag" 2>/dev/null || echo angle)
now() { python3 -c 'import time; print(time.time())'; }
t() { local s e; s=$(now); npx remotion render "$C" /tmp/_bench.mp4 --frames=0-$1 --scale=$2 --gl="$GL" --muted --log=error --timeout=240000 >/dev/null 2>&1; e=$(now); python3 -c "print($e-$s)"; }
for sc in 0.5 1 1.5; do a=$(t 4 $sc); b=$(t 24 $sc); python3 -c "print(f'scale $sc: {($b-$a)/20:.2f} s/frame  (gl=$GL)')"; done

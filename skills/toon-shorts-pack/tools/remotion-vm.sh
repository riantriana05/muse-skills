#!/usr/bin/env bash
# VM-local wrapper (added during install, 2026-12-16).
# Runs the Remotion CLI in engine/ with the two fixes this VM needs:
#  1. vm-port-fix.cjs preload (sandbox accepts 0.0.0.0 connections on any
#     port, which breaks Remotion's port probe).
#  2. Proxy env vars unset (local CDP/bundle-server traffic must not be
#     routed through the egress proxy).
# Usage: tools/remotion-vm.sh still Main --frame=30 --gl=swangle --output=/tmp/x.png
#        tools/remotion-vm.sh render Main out.mp4 --gl=swangle
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/engine"
exec env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY \
  -u ALL_PROXY -u all_proxy -u NODE_USE_ENV_PROXY \
  NODE_OPTIONS="--require $ROOT/tools/vm-port-fix.cjs" \
  npx remotion "$@"

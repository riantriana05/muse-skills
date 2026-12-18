# START HERE (for the user)

1. Open a new chat with your coding agent (Hermes, Claude Code, ...) in this folder, or attach this zip.
2. Say: "Read MASTER-PROMPT.md and start." The agent installs everything, detects the GPU and benchmarks the render speed.
3. Give it your script and voiceover. It plans the scenes, shows look-dev stills for anything new (approve or correct
   them), builds, checks and renders.
4. Ask for changes; only the changed scenes are re-rendered.

On a Mac the agent should report `gl=angle` after setup. If it reports `swangle`, rendering runs on the CPU and is slow.
Pack contents: the Stick3D engine and pipeline, inkbeat-shorts field notes, QA scripts and an optional hi-fi engine
(MIT, see `licenses/`), plus Mac/GPU fixes, render tiers and an asset library. The Stick3D files came without a license
file; check their origin before redistributing this pack.

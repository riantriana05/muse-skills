# ASSET LIBRARY (reuse first; every new world, character or prop is built once and registered here)

New worlds and characters are the expensive part of a video: the agent has to design them in code and iterate on the look.
Rendering them is cheap. So the first time something is built it goes into the library, and every later video reuses it.

## Where things live
- `engine/src/style/` - generic building blocks (toon primitives, puppet, camera rig, props). Shared by every world.
- `engine/src/library/worlds/<world-id>/` - one folder per world (set): `World.tsx` (exports the set component(s)), `palette.ts`
  (colour world + lights), `README.md` (what it is, look-dev stills, s/frame measured, which videos used it).
- `engine/src/library/cast/<character-id>.ts` - one file per recurring character: a `Look` for `puppet.ts` (outfit, hair,
  accessories, colours) plus default pose params and a one-line personality note. A character must look the same in
  every video it appears in.
- `engine/src/library/props/` - props too specific for `style/` (a branded machine, a story object). Generic props go to
  `engine/src/style/extra.tsx` and `rules/ACTION-LIBRARY.md` instead.
- Import library code into a video with relative paths from `engine/src/videos/<name>.tsx`
  (e.g. `../library/worlds/bakery/World`). The library must stay inside `engine/src/` so `three`/`react` resolve from
  `engine/node_modules`. Keep library files free of video-specific timing.

## The workflow for something new
1. Search this file first. Reuse or extend an entry if anything is close.
2. Look-dev before motion: build the world/character, render 3-5 stills at `--scale=0.4` (wide, medium, close, two
   lighting moods), make a contact sheet, show the user and wait for approval before animating.
3. Register it below (id, path, one-line description, s/frame from `tools/bench_render.sh`, first video).
4. New poses/actions go to `rules/ACTION-LIBRARY.md` with their parameter names.

## Registry
| id | type | path | description | s/frame (scale 1) | first used in |
|---|---|---|---|---|---|
| nvidia-office | world | engine/src/videos/NvidiaV4.tsx (inline) | blue office, wood CEO room, throne hall, Wall St door | measure | nvidia-v4 |

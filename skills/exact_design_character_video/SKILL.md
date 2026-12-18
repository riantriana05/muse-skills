# Exact Design Character Video

## Decide whether the design must stay exact

- Treat wording that the design must stay the same, match the sent image, or be as similar as possible as an exact design requirement, not as a style reference.

- Name the tradeoff in the first reply when exact design and lively new poses are both required. A redraw can move freely but changes the design, while cut out pieces of the original keep the lines but stay locked near the original pose.

- Ask which route the user wants only when the choice changes who does the generation. Offer the image to video prompt pack route first when the user already has such a tool and exact design matters most.

## Prove design and motion before a full render

- Show one still frame built from the actual production method before rendering a full local video, and wait for the user to judge the design against the sent image.

- Treat approval of a still frame as approval of the design only. It does not prove the motion will look good.

- Show a short motion test of a few seconds from the same method before a full render whenever limbs are cut out, rotated, or slid from a still image. Walking, waving, and talking must all appear if the full video needs them.

- Stop local redraw iterations after the user rejects a redraw as not matching the image. Do not send another close redraw hoping it will pass, and do not render a full cut out video from an approved frame without the motion test.

## Build the image to video prompt pack

- Split the story into clips that fit the per clip length of the tool the user will use, and give each clip one scene, one main action, and only the dialogue that fits that length.

- Tell the user to use the same supplied image as the starting image for every clip, so the design anchor does not drift between scenes.

- Write each prompt to animate the supplied image exactly as drawn, naming the fixed traits to keep, the colours that may stay, and the redesigns to avoid, then the action, camera, aspect ratio, and dialogue in the language the characters speak.

- Keep character names, voice descriptions, clothing, and background treatment identical across every clip prompt, and repeat them in full because each clip is generated separately.

- Put a negative prompt in its own block only when the target tool has a separate negative prompt field. Otherwise fold the avoid list into each clip prompt.

## Present the pack ready to copy

- Deliver the pack as a short clip heading followed by one code block per clip, with nothing inside a block except the prompt the user pastes.

- Keep explanations, translations, scene summaries, and credit notes out of the pack. Give a translation or usage note only when the user asks, in a separate message after the pack.

- State any material generation cost or clip limit in one short line before the pack only when the user has not already been told. Never interleave it between clips.

- Offer to stitch the returned clips and add subtitles after the pack, in one line, so the user knows the next step without hunting through instructions.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use a local redraw route when the user accepts a design inspired by the image rather than the exact design, because it gives freer poses and full local control.

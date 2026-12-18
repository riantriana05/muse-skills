# Social Publishing Browser Sessions

## When this correction applies

- Apply this amendment when a post goes out through `browser.browse` because no connector covers that destination or account, especially for a scheduled post or the same video going to several destinations.

- Treat a signed in browser session as observed state with an unknown expiry, never as a saved login. Do not promise that the next upload will need no sign in or verification.

## Check every session before the slot

- Verify each destination in the browser profile that will upload, before promising a posting time. Confirm the current handle or channel name from the live page rather than from memory, since the user may have renamed the account, and confirm the upload page opens with no sign in or reverification prompt waiting.

- Recheck the sessions again shortly before a scheduled slot, early enough that the user can still act before the slot. A session that worked for an earlier upload the same day does not prove the next upload will pass.

- Keep destinations independent. When one destination is blocked on sign in or verification, finish and report the destinations that can proceed instead of holding the whole post.

## Ask the user to verify only once, with the exact step

- Reopen or reload the destination and confirm the sign in or verification prompt is still present before asking the user to act. A stale report from an earlier attempt is not proof the session is gone.

- Name the one exact step the user must take first, such as approving the sign in prompt on their phone and choosing the number the page shows. Mention browser takeover only when phone approval cannot clear the prompt.

- Say where the browser view lives in that first message. When the conversation is in a messaging app without a browser view, say so plainly and direct the user to the Muse chat that started the upload instead of telling them to open a browser they cannot see.

- Change the instruction when the user says they cannot find it. Do not repeat the same directions. Offer the phone approval step or a direct link to the site for their own device, and say that signing in on their own device does not sign in the Muse browser.

## Report scheduled and running posts by destination

- State a scheduled time as the time uploading starts, not the time the post will be live, unless the platform native scheduling is verified on the page. Upload and processing can run well past the slot.

- Answer a status question with the state of each destination, covering the live link, uploading since when, blocked on what, or not started yet, plus when you last checked and whose action comes next.

- Never answer a status chase with only that posting is in progress or being monitored. If nothing has changed since the last check, say that and give the blocker or the last observed step.

- Send each live link as soon as that destination is verified live, in the chat where the user ordered the post, rather than waiting for every destination to finish.

## Available connectors

- [Facebook](/opt/hatch/connectors/facebook_cli/CONNECTOR.md) for personal Reels and Page posts when it covers the destination, so the browser route is only for what it does not cover.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- Use these through `browser.browse` when no connector covers the account. Carry the exact approved media, caption and destination into the task, and have it verify the signed in identity and return the live link for that destination alone.

- [YouTube Studio](https://studio.youtube.com/) for uploading and scheduling videos on the signed in channel.

- [TikTok Studio](https://www.tiktok.com/tiktokstudio/) for uploading and scheduling TikTok videos.

## Alternatives for better results

- Use the platform native scheduling when the signed in page offers it and the scheduled state can be read back, because the platform then owns the publish time instead of a browser task starting at the slot.

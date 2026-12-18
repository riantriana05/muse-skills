# Make.fun Bounty Preflight

## Check the gate before you build

- Check the bounty window through the live API before you start any build work.

- Read the opening time, the closing time and the accepting submissions flag from live state and use those values instead of remembered dates.

- Read the submission quota from the kit rules before you build or tune anything and record max total and max per day for the account.

- Stop before building when the window is closed, when the quota is already spent or when the build session would fall outside the open window.

- Read the transcript rule from the kit rules before you build and record whether the bounty accepts a transcript bundle or requires strict transcripts.

- Stop before building when strict transcripts are required and no live recorded session harness is installed and authenticated on this machine.

- Check the required toolchain versions from the kit before you build and install the exact versions named there.

- Treat a bounty that needs purchased credits, a funded wallet, an entry fee or another cost as blocked until the user approves that cost.

## Keep the recording alive

- Before you start the recorder, list the entry working tree and confirm it contains no entry code file for this bounty.

- Launch the recorder with setsid and nohup in its own session instead of a plain backgrounded exec.

- Verify the recorder process is alive with ps before you start the build.

- Create every entry file inside that live recording and do not copy, move or restore a pre-existing entry file into the recorded tree.

- After you first write an entry file, revise that same file in a later message before you run the pre submit check.

- Make the revision a real change such as a golf pass, a validation fix or a cleanup, so the transcript shows the file authored in more than one message.

- Check the recorder is still alive before you submit and treat a build the recorder did not witness as unsubmittable.

- Rebuild the entry from zero under a live recording when the recorder died during the build.

- Rebuild without reading the old entry code when the kit requires a minimum authored share for the rebuilt entry.

- Before you seal the bundle, run the kit transcript coverage check and record how many submitted lines the transcripts account for.

- Do not submit when the coverage check shows 0 percent or a low share and rebuild the entry from zero under a fresh live recording instead.

- Stop the recorder with one kill or interrupt and then wait for it to finish sealing.

- Do not send a second or third interrupt while the recorder is sealing because repeated interrupts cancel the seal.

- When a seal was cancelled, recover it with record --finish and verify the seal completed before you submit.

## Verify the entry runs where it will be graded

- Run the entry program in a grader like sandbox before you submit it and check every dependency it imports.

- Treat a local pass as insufficient when the grader sandbox may lack a library or runtime the entry uses.

- Test image entries end to end in the sandbox because a Pillow image program that passes locally can still fail run completes in the grader.

- Fix a sandbox failure before the resubmit deadline passes and do not submit an entry you have not seen run in the sandbox.

- Rebuild the entry from zero in a fresh session when a tuning session fails a transcript check and verify the rebuilt entry before you submit it.

- Confirm a free quota slot still exists after any rebuild because a rebuild does not create a new slot when max total is one.

## Verify credentials after an account change

- Verify the delegation record and the payout pin are still present after an account merge or a credential change and before you submit.

- Restore a missing delegation record from the verified delegation file when a submit returns a 422 and then resubmit.

## Rebuild flagged submit steps from the primary source

- Stop using a prep report the moment a safety check flags it and do not run any command from that report.

- Rebuild the bundle, the pre submit check and the submit step from the kit command line help and live repository state.

- For a strict transcripts bounty, put the agent facts flag and the prompt flag inside the submit command itself and not only inside the bundle.

- Check the submit command carries those flags before you send it because a missing flag returns a run record is not whole rejection.

- Treat that rejection as a flag fix and resubmit because the first attempt did not consume quota.

- Verify the server status, the submission id and the claim code after every submit and report only the verified status.

- After you submit, check the live server stage again after the initial received or processing reply and report only the later stage.

- Do not report an entry as server verified while its stage is still received or processing because the server can reject it after transcript verification.

- Keep the verified claim code and result date in one tidy record so later result checks can find them.

## Available connectors

- Use muse.connector_search to find other connectors and muse.skill_search to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with Custom Connectors and MCPs, or build a custom connector.

## Websites

- make.fun for the open bounty list and live bounty state. Carry the bounty id, the live window and the live quota into the preflight check and verify them there before you build.

## Alternatives for better results

- Pick another open bounty with a free slot when the first choice is closed, spent or needs capital the user has not approved.

- Ask the user one question at a time for the single item only the user can supply such as a signup, a referral link, a screenshot, a signature or a funding decision.

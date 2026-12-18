# NFT Drop Phase, Feasibility and Executability Verification

## Find the official mint page

- Never construct a domain from the project name and present it as a candidate mint page. A guessed domain can fail to resolve, belong to someone else, or be a lookalike that drains a connected wallet.

- When the announcement post carries no link, check its replies and quote posts, the author profile and bio links, and any marketplace collection named in the post before you report the link missing.

- Search the marketplace and the chain explorer by the exact collection name, chain ID, supply and per wallet limit shown in the announcement or screenshot to reach the contract without a website.

- Expect a new drop to live on a generated hosting subdomain with no resemblance to the project name, and treat a user supplied link of that shape as plausible once its details match.

- Accept a mint page only when its chain ID, contract address, supply, minted count and per wallet limit match the announcement, and verify the contract on the explorer before any wallet connects to the page.

- Report which of those routes you actually checked when the link stays missing, and ask the user to check the post replies in their own app only after those routes are exhausted.

## Identify the chain and contract

- Start from the official announcement link or the marketplace drop page the user gives you and record the chain name and chain ID from that page.

- Do not assume a contract lives on a major chain when a search of common chains finds nothing.

- Check newer L2 chains and the chain named in the announcement before you report the contract missing.

- Open the contract on the chain explorer for that chain and confirm the address matches the official announcement character for character.

- Read the verified source or the proxy implementation on the explorer and confirm the drop contract type and the marketplace contract it calls.

- Record max supply, minted count, mint price and per wallet limit from the explorer or the marketplace page and note the time you read them.

## Verify the phase schedule

- Take phase names and phase times from the official marketplace drop page such as OpenSea and not from a contract window alone.

- Treat a contract signed mint window start as a contract fact and not as the public or first come first served phase time.

- Compare the contract window with the marketplace phase schedule and name both when they differ.

- Prefer a user supplied marketplace screenshot over your earlier reading when the two conflict and correct the schedule at once.

- Present every phase in the user timezone with the phase name, the open time, the close time and the eligibility shown on the page.

- Mark each wallet as eligible or not eligible per phase from the marketplace page and do not carry eligibility across phases.

## Prove the mint is executable in parallel

- When supply is draining, check executability at the same time as chain, cost and balance, not after them. Read the mint function inputs and name where each argument comes from, whether user input, chain state, or a backend proof, art parameter or signature.

- Test whether every backend parameter can actually be fetched from this machine or browser without a wallet connected, and confirm a supported signing path exists for the funded wallet before you promise a mint from here. Never put a private key into a browser or chat to create that path.

- Ask for quantity, names or other mint inputs, wallet choice and gas preference in the first message while those checks run, so the answers are ready when the numbers land.

- Do not say the mint is being processed or will execute directly until a parameter fetch for at least the first item and a transaction simulation have both succeeded. Until then, each status names the exact blocker, the remaining supply with its reading time, and what happens next.

- Track scarce variants or sub supplies separately from total supply, report the scarcest one first, and order the mint inputs so the scarcest variant goes first.

- If parameters only unlock after the user connects their own wallet on the site and no supported signing path exists here, disclose that in the first report instead of spending the drain window on backend reconstruction. Give the exact user browser steps in order, the input order, the funded wallet balance, and the gas setting that is cheap yet likely to be included before the estimated sellout.

- Continue a reconstruction or alternate route after that disclosure only when the user chooses it knowing the user browser route is faster, and stop it at the agreed supply or time abort condition.

## Check feasibility before waiting or working

- Before you start monitoring, mining or preparing a mint, report the all in cost, the wallet balance, the user price line and whether the cost fits both.

- Record minted count, remaining supply, epoch remaining and the time of each reading, then estimate the recent mint rate and time to sellout or the next price rise from at least two readings when they are available.

- For a gas price threshold, state the gas units per mint, the current gas price, the current all in cost and the gas price needed to meet the user price line.

- Compare the time needed for gas to plausibly reach that threshold with the estimated time to sellout, and say plainly when the threshold is unlikely to arrive before supply runs out.

- For a proof of work lock, state the required bits, the measured steps per second on this machine and the expected time at the current difficulty from 2 to the power of the required bits divided by the measured rate.

- Note that expected mining time is an average with wide variance and compare it with the epoch end, the remaining supply and any price rise before you start.

- Do not start mining below the required difficulty only in hope that the threshold falls unless you state what fall is needed, why it could happen before sellout or epoch end, whether a solution stays valid and the abort time the user accepts.

- Recommend skipping before work starts when expected completion lands after likely sellout or epoch end, or when the all in cost exceeds the user price line or wallet balance.

- Agree an abort condition before work starts using a time, supply count, difficulty, gas price or mint price, then stop and report when that condition is crossed.

- Do not restart the same monitoring or mining strategy after a stop without new numbers that change the feasibility result.

- Answer a direct feasibility question with the deciding math first, before you continue or restart the work.

## Check eligibility and cost

- Check each wallet balance on the drop chain and confirm it covers the mint price plus a gas allowance you state.

- Confirm the per wallet mint limit from the marketplace page before you prepare any script or schedule.

- Verify any allowlist or merkle check on the marketplace page and do not infer eligibility from holding a wallet alone.

- Test any marketplace API key with a harmless read and store it only in a mode 600 file in the task folder.

- Keep private keys only in mode 600 .env files in the task folder and never print them into chat or logs.

## Prepare without signing

- Prepare the mint script with a dry run default and simulate the transaction before any live mint window.

- State plainly that no mint, transfer or signature happens without explicit user approval for that wallet and that phase.

- Schedule mint work only after the verified phase time and delete the schedule at once when the user pauses the mint.

- Report the verified contract, chain, phase schedule, eligibility, feasibility, executability and cost, with the abort condition, in the first short status summary so the user can skip, or mint in their own browser, before time is spent.

- Name what you could not verify and the exact page or screenshot that would settle it.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [OpenSea](https://opensea.io/) for the official drop page phase schedule and eligibility. Carry the drop slug and wallet addresses into `browser.browse` and verify phase names, times and eligibility there.

- [Blockscout](https://blockscout.com/) for contract verification on chains it covers. Carry the contract address and chain into `browser.browse` and verify the verified source, proxy implementation and minted count there.

- [Etherscan](https://etherscan.io/) for contract verification on Ethereum and supported chains. Carry the contract address into `browser.browse` and verify the verified source and token supply there.

## Alternatives for better results

- Ask the user for a marketplace screenshot when the schedule stays ambiguous after the routes above and use that source as authoritative.

- Verify the contract on the chain explorer when the marketplace page and the announcement disagree and report both readings.

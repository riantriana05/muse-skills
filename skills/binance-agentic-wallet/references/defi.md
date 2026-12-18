# DeFi Commands

Query DeFi protocols, investment opportunities, and the user's DeFi positions. Execute DeFi transactions (deposit, redeem, LP, claim).

**Sign-in required:** all `defi` commands need an active Agentic Wallet session. If the user is not signed in, ask them to sign in first (`auth signin`).

**Preview before executing:** before any state-changing command (`deposit`, `redeem`, `lp-add`, `lp-remove`, `claim`), call `defi preview --action <action> ...` with the same parameters. Show the estimated fee, balance changes, and any warnings. Proceed only after the user confirms, unless they explicitly ask to skip confirmation.

**Shared parameters and returns:**

- `--gasLevel`: `LOW` / `MEDIUM` (default) / `HIGH`.
- `--slippageBps`: integer `1`–`4999` (e.g. `500` = 5%); default `auto` = 1% (100 bps).
- State-changing commands return `data.txHash`; `redeem` may also return `redeemDelayDays` (see below).
- Amounts are in human-readable units (e.g. `1.5`) unless stated otherwise.

## Post-trade verification

After a successful state-changing call, backend data is not immediately consistent. When the user asks to verify:

1. **On submit, set expectations.** A returned `txHash` means only that the transaction was submitted — it may still be pending, revert, run out of gas, or be dropped. Say it is submitted, not yet confirmed on-chain, and data may take a moment to update. Do not claim completion, and do not run a verification query immediately; it will show stale data.
2. **First verification is a normal query:** `defi position` without `--refresh`. Most of the time the data is already updated.
3. **If still stale,** you may call `defi position --refresh` once. Never chain `--refresh` calls: it is server-side rate-limited and refreshes must be spaced at least several minutes apart. This is the only sanctioned exception to not passing `--refresh` by default.
4. **On a `--refresh` rate-limit error,** do not surface the raw error. Fall back to a regular query, present what is available, and tell the user data may still be syncing and to retry after a few minutes.
5. **Never call a transaction failed from a stale read.** `txHash` does not prove on-chain success, and backend position queries lag the chain, so a stale read is not evidence of failure either. Say it is syncing and to check the block explorer for the tx's on-chain status.

## Display rules (all `defi` commands)

Format the fields below to exactly 2 decimal places (round half-up), keeping trailing zeros and the unit; never use scientific notation. The exception is `apyDisplay`, which is quoted verbatim.

| Field kind | Render as |
|---|---|
| APY/APR | Quote `apyDisplay` verbatim, e.g. `"4.32%"`, `"212.00%"` |
| TVL (USD) | `$1,187,356,864.00` from `tvl: "1187356864"` |
| USD values (`tokenValue`, `protocolTotalValue`, `deFiTotalValue`, `fdv`, `valueUsd`) | `$57.40`, `$1,807.99` |
| Health factor (`healthRate`) | `1.85` |
| Ratios/shares 0–1 (`ratio`) | `50.00%` from `"0.5"` |
| Slippage (`slippageBps`) | `1.00%` from `"100"` |

- `apyDisplay` is pre-formatted by the backend (e.g. `"99.63%"`, `"6,800.00%"`). Quote it verbatim — never re-compute, re-round, reformat, or drop the thousands separator.
- `apyBps` is numeric APY in basis points (1 bps = 0.01%): `9963` = 99.63%. Use it only for sorting, filtering, and comparisons — never for display, and do not multiply, divide, or convert it. The raw decimal `apy` field is no longer returned.
- APY/APR is base only; it excludes earn-campaign/promotional APY and may differ from the protocol's website. Mention this if the user asks why.
- In `defi protocol-list`, APY is the **max** across the protocol's pools, not the rate every pool earns. Call it "max APY" or "up to X%". Per-investment APY comes from `defi investment-list --defiProtocolId <id>`.
- `apyType` is `"APY"` (compounded) or `"APR"` (simple); it only labels the rate.
- `tokenAmount` keeps its original precision (8+ decimals); do not force 2 decimals. Numeric IDs (`nftId`, `tickLower`, `tickUpper`, `unlockTime`, chain IDs) are integers; never reformat them.

## `defi protocol-list`

List DeFi protocols with TVL and APY metrics.

```bash
baw defi protocol-list [--binanceChainId <id>] [--investType Earn|LiquidityPool] [--sortField apy|tvl] [--sortDirection ASC|DESC] [--page <n>] [--size <n>] --json
# e.g. baw defi protocol-list --binanceChainId 56 --investType Earn --json
```

All parameters optional: `--binanceChainId` filters by chain (`56` = BSC); `--investType` filters by type; `--sortField` defaults to `tvl`; `--sortDirection` defaults to `DESC`; `--page` defaults to `1`; `--size` defaults to `200` (max `200`).

## `defi protocol-info`

Detailed information about one protocol: description, website, supported chains, TVL, tags, founding year, FDV, funding, social links, team, security scores, highlights, and FAQ.

```bash
baw defi protocol-info --defiProtocolId <id> --json
```

`--defiProtocolId` is required.

## `defi investment-list`

List investment opportunities. `--investType` is required.

```bash
baw defi investment-list --investType Earn|LiquidityPool [--defiProtocolId <id>] [--contractAddresses <addrs>] [--binanceChainId <id>] [--sortField apy|tvl] [--sortDirection ASC|DESC] [--page <n>] [--size <n>] --json
```

Optional: `--defiProtocolId`; `--contractAddresses` (comma-separated token contracts, max 2); `--binanceChainId`; `--sortField` defaults to `apy`; `--sortDirection` defaults to `DESC`; `--page` defaults to `1`; `--size` defaults to `20` (max `100`).

## `defi investment-info`

Full details for one investment: APY, TVL, pool address, fee rate, and asset/reward/LP/borrow token lists.

```bash
baw defi investment-info --investmentId <id> --json
```

`--investmentId` is required. `investable: true` allows all operations. If `investable` is `false`, the product is delisted: refuse new `deposit` / `lp-add` requests and tell the user; only redeem / lp-remove / claim remain available.

## `defi position`

The user's positions across all supported protocols, as a hierarchy: Protocol → Pool → PositionCollection → Position → Token (supply / borrow / reward).

```bash
baw defi position [--address <address>] [--binanceChainId <id>] [--defiProtocolId <id>] [--refresh] --json
```

All optional: `--address` defaults to the user's wallet; `--binanceChainId` and `--defiProtocolId` filter. `--refresh` force-refreshes past the cache and is server rate-limited (space refreshes several minutes apart) — do not pass it by default, only when the user explicitly asks to refresh/sync/reload/get the latest positions, or in the post-trade flow above.

Reading the response:

- Total value: `deFiTotalValue`. Per protocol: `deFiProtocolVOList[].protocolName` + `protocolTotalValue`.
- Lending health: in a `poolType=Lending` pool, `positionCollectionDetail.healthRate`. Below 1.5 is high risk — surface a warning, do not auto-act.
- LP positions: pools with `poolType="Liquidity Pool"`; `positionDetail.nftId` is the NFT ID. `positionDetail.active=false` means the current price is outside `tickLower..tickUpper` (out of range).
- Claimable rewards/fees: `tokenList.reward[]`. Borrowing: `tokenList.borrow[]` (Lending only).
- Always show contract addresses alongside token symbols (symbols can be spoofed). Group by `protocolName`; one `defiProtocolId` may span several `protocolId`s.
- `tickLower`/`tickUpper` are raw ticks; do not convert to a USD price range unless the user explicitly asks.

Protocol support, redemption-in-progress, and claimable-redemption status are derived from the response, not returned directly — see the position guide in Detail Files.

## `defi deposit`

Deposit / stake / supply assets to a protocol.

```bash
baw defi deposit --investmentId <id> --tokenAddress <address> --amount <amount> [--gasLevel <level>] --json
# e.g. --investmentId 0e82... --tokenAddress 0x55d398326f99059fF775485246999027B3197955 --amount 1.5
```

`--investmentId` (from `investment-list`), `--tokenAddress`, and `--amount` are required.

## `defi redeem`

Redeem / unstake / withdraw assets.

```bash
baw defi redeem --investmentId <id> --tokenAddress <address> [--amount <amount>] [--ratio <ratio>] [--gasLevel <level>] --json
```

`--investmentId` and `--tokenAddress` are required, plus exactly one of `--amount` or `--ratio` (ratio in `(0, 1]`); they are mutually exclusive.

`redeemDelayDays` in the response is an optional list of strings:

- Empty or absent: one-shot redeem; funds credit when the tx confirms. No second step.
- Present: the protocol imposes a lock-up. A single or repeated value is a fixed wait (`["7", "7"]` = claimable 7 days after submission); two distinct values are a range (`["7", "15"]` = sometime between 7 and 15 days). Tell the user when funds will be claimable, and that they must later call `defi claim --claimType REDEMPTION --redemptionId <id> ...` to actually withdraw. Until then the position shows as redemption in progress, then claimable (see position guide).

## `defi lp-add`

Add liquidity (create a position or top up an existing one).

**You name one token; the wallet debits both.** `lp-add` takes one `--tokenAddress` + `--amount`, but the wallet does not swap it into the paired token. The user must already hold both pool tokens in the correct ratio for the chosen price range.

```bash
baw defi lp-add --investmentId <id> --tokenAddress <address> --amount <amount> [--nftId <id>] [--priceRange <percent>] [--tickLower <tick>] [--tickUpper <tick>] [--slippageBps <bps>] [--gasLevel <level>] --json
```

Required: `--investmentId`, `--tokenAddress`, `--amount` (amount of the named token only, not the combined total). Provide exactly one position source:

- `--nftId`: top up an existing V3/V4 LP NFT position.
- `--priceRange`: new position centered on the current pool price, in percent (`5` = ±5%).
- `--tickLower` + `--tickUpper`: new position at raw int24 ticks, aligned to the pool's tickSpacing.

## `defi lp-remove`

Remove liquidity from an LP position.

```bash
baw defi lp-remove --investmentId <id> --nftId <id> --ratio <ratio> [--slippageBps <bps>] [--gasLevel <level>] --json
```

All of `--investmentId`, `--nftId`, and `--ratio` are required; `--ratio` is in `(0, 1]` and `"1"` removes the full position.

## `defi claim`

Claim LP fees, protocol/investment rewards, or matured redemptions.

```bash
baw defi claim --claimType <type> [--investmentId <id>] [--defiProtocolId <id>] [--nftId <id>] [--redemptionId <id>] [--tokenAddress <address>] [--gasLevel <level>] [--binanceChainId <id>] --json
```

`--claimType` is required: `REWARD_PROTOCOL` / `REWARD_INVESTMENT` / `LP_FEE` / `REDEMPTION`. Required companions by type:

- `--investmentId`: for `REWARD_INVESTMENT`, `LP_FEE`, and `REDEMPTION`.
- `--defiProtocolId`: for `REWARD_PROTOCOL`.
- `--nftId`: for `LP_FEE`.
- `--redemptionId`: for `REDEMPTION`; it is the `positionDetail.positionIndex` returned by `defi position`.

Optional: `--tokenAddress` limits the claim to one token. `--binanceChainId` defaults to `56` and is only needed when `--investmentId` is absent (`REWARD_PROTOCOL`).

## `defi preview`

Preview a transaction without broadcasting: estimated gas, balance changes, warnings.

```bash
baw defi preview --action DEPOSIT|REDEEM|LP-ADD|LP-REMOVE|CLAIM [--investmentId <id>] [--tokenAddress <address>] [--amount <amount>] [--ratio <ratio>] [--nftId <id>] [--priceRange <percent>] [--tickLower <tick>] [--tickUpper <tick>] [--slippageBps <bps>] [--claimType <type>] [--defiProtocolId <id>] [--gasLevel <level>] [--binanceChainId <id>] --json
# e.g. baw defi preview --action DEPOSIT --investmentId 0e82... --tokenAddress 0x55d3... --amount 1.5 --json
```

`--action` is required; the other parameters match the corresponding action command above.

Response fields:

- `balanceChange[]`: expected per-token changes. `amount` is signed (positive = inflow, negative = outflow); `valueUsd` is the absolute USD value, always non-negative. Render as before/after balance impact.
- `feeAndContract.estimatedNetworkFee`: estimated gas; `amount` is in the chain's native gas token (`tokenSymbol`, e.g. BNB).
- `feeAndContract.interactWith.address`: the contract the main tx will call; show it for transparency.
- `warnings[]`: non-blocking pre-flight warnings (e.g. health factor). Surface all of them before the user confirms.

## Detail Files

- `~/workspace/custom-skills/binance-agentic-wallet/references/defi-position-guide.md` — full `defi position` hierarchy, field reference, derived insights (protocol support, redemption in progress/claimable), and an abbreviated example. Open with `muse.read` when interpreting a position response beyond the summary above.
- `~/workspace/custom-skills/binance-agentic-wallet/references/defi-response-examples.md` — example JSON for `protocol-list`, `protocol-info`, `investment-list`, `investment-info`, state-changing commands, and `preview`. Open with `muse.read` when a response field is unfamiliar or exact field names are needed.

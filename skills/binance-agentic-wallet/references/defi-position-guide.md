# DeFi Position Guide

Detail for `baw defi position` in [defi.md](defi.md). Open this when interpreting a position response beyond total value, protocol totals, lending health, LP range, borrowing, or claimable rewards.

## Response hierarchy

```
Response
└── deFiTotalValue  (USD total across all protocols)
└── deFiProtocolVOList[]                       ← Protocol layer
    ├── binanceChainId / protocolId / defiProtocolId / protocolName
    ├── protocolTotalValue
    ├── healthRiskThresholds  (JSON string with health-factor color thresholds for Lending)
    └── poolList[]                              ← Pool layer
        ├── bnPoolId / poolCa / poolType / poolTemplateCode
        ├── poolDetail  (feeTier, spokeName, vaultName, etc — varies by poolType)
        └── positionCollectionList[]            ← PositionCollection layer
            ├── positionCollectionId / positionCollectionTotalValue
            ├── positionCollectionDetail  (healthRate for Lending, collectionDisplayName)
            └── positionList[]                   ← Position layer
                ├── positionId / underlyingAssetName / underlyingAssetId
                ├── assetType  (null / "locked" / "farming")
                ├── investmentIds[]
                ├── positionDetail  (nftId, tickLower, tickUpper, unlockTime, ...)
                └── tokenList                    ← Token layer (grouped by type)
                    ├── supply: TokenVO[]
                    ├── borrow: TokenVO[]
                    └── reward: TokenVO[]
```

## Field reference

| Layer | Field | Meaning |
|---|---|---|
| Protocol | `protocolId` | Chain + version unique (e.g. `bsc_protocol_abc`, `bsc_protocol_xyz`) |
| Protocol | `defiProtocolId` | Cross-chain protocol group (e.g. `protocol_abc`, `protocol_xyz`) |
| Pool | `poolType` | `Lending` / `Liquidity Pool` / `Farming` / `Locked` / `Yield` / etc. |
| Pool | `poolTemplateCode` | Drives client rendering (e.g. `Concentrated_Liquidity_V3`, `Lending_Hub_Spoke`) |
| PositionCollection | `positionCollectionDetail.healthRate` | Lending account health factor (only present for `poolType=Lending`) |
| Position | `assetType` | `null` for normal, `"locked"`, or `"farming"` |
| Position | `tokenList.supply` / `borrow` / `reward` | Tokens grouped by direction |
| Position | `positionDetail.tickLower/tickUpper` | LP V3/V4 price range as raw ticks (no auto-conversion) |
| Position | `positionDetail.unlockTime` | Lock-end timestamp (seconds) for `Staked_Locked` pools |
| Position | `positionDetail.unlockTimeReached` | Boolean; whether `unlockTime` has passed (computed server-side). Use it directly — do not re-compute from current time. |
| Position | `positionDetail.nftId` | NFT-based LP position ID |

## Derived insights

These concepts are not returned directly; derive them from the response.

| Concept | How to derive |
|---|---|
| Protocol supported by Binance Wallet | Reuse `defi protocol-list` results already in the current conversation context — a position's `defiProtocolId` in those results means supported. Do **not** auto-invoke `defi protocol-list` just to check this. If the user has not run `defi protocol-list` in this session and explicitly asks "is this protocol supported", suggest they run `defi protocol-list` to get the supported set. |
| Redemption in progress | `poolType="Staked"` and `assetType="locked"` and `positionDetail.unlockTime` is set and `positionDetail.unlockTimeReached=false`. Show `unlockTime` so the user knows when funds will be claimable. |
| Claimable redemption | `poolType="Staked"` and `assetType="locked"` and `positionDetail.unlockTime` is set and `positionDetail.unlockTimeReached=true`. Tell the user they can call `defi claim --claimType REDEMPTION ...`. |

## Abbreviated example

```json
{
  "success": true,
  "data": {
    "deFiTotalValue": "1807.99",
    "deFiProtocolVOList": [
      {
        "binanceChainId": "56",
        "protocolId": "bsc_protocol_abc",
        "defiProtocolId": "protocol_abc",
        "protocolName": "Protocol ABC",
        "protocolTotalValue": "57.40",
        "healthRiskThresholds": "{...}",
        "poolList": [
          {
            "poolType": "Lending",
            "poolTemplateCode": "Lending_Hub_Spoke",
            "poolDetail": { "spokeName": "Main Market" },
            "positionCollectionList": [
              {
                "positionCollectionDetail": { "healthRate": "1.85" },
                "positionList": [
                  {
                    "underlyingAssetName": "USDT",
                    "tokenList": {
                      "supply": [
                        { "tokenSymbol": "USDT", "tokenAddress": "0x55d3...", "tokenAmount": "100", "tokenValue": "100.00" }
                      ]
                    }
                  }
                ]
              }
            ]
          }
        ]
      }
    ]
  }
}
```

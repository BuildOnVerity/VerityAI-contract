# VerityAI Contracts

**The Reputation & Intelligence Layer for Web3**

AI-powered reputation network measuring credibility, influence, and contribution across digital markets.

Transforms information, predictions, research, and market signals into verifiable reputation assets.

---

## Deployed Contract

| Network       | Contract          | Address                                      | Explorer                                                                 |
|---------------|-------------------|----------------------------------------------|--------------------------------------------------------------------------|
| BSC Mainnet   | `VeritySignal`    | `0x635F97bbf71c4DdA35e31111D8ABFc27B6cfcF28` | [BscScan](https://bscscan.com/address/0x635F97bbf71c4DdA35e31111D8ABFc27B6cfcF28) |

---

## VeritySignal

On-chain registry for structured **Signals**.

Users submit signals with clear verification criteria and time windows. After official review + AI reputation engine verification, signals become public trackable reputation assets linked to the creator’s profile.

### Core Features

- **Value by Verification** — Accuracy becomes structured reputation assets that accumulate over time
- **Dual Filter** — Official review + AI reputation engine (quality & manipulation detection)
- **Multi-source Verification** — On-chain data, market data, official statements, governance results
- **Domain-based Reputation** — Reputation assessed by domain

### Functions

| Function              | Description                              |
|-----------------------|------------------------------------------|
| `createSignal(...)`   | Create a new structured signal           |
| `getSignal(uint256)`  | Retrieve a signal by ID                  |
| `getSignalsCount()`   | Get total number of signals              |
| `totalSignalsByCreator(address)` | Signals created by an address     |

### Events

- `SignalCreated(address indexed creator, uint256 indexed signalId, ...)`

---

## Repository Structure

```
contracts/
└── VeritySignal.sol    # Main signal registry contract
```

---

## Official Links

- **Website**: [https://www.verity-ai.xyz](https://www.verity-ai.xyz)
- **Create Signal**: [https://www.verity-ai.xyz/create](https://www.verity-ai.xyz/create)
- **X (Twitter)**: [https://x.com/BuildOnVerity](https://x.com/BuildOnVerity)
- **Telegram**: [https://t.me/VerityGlobal](https://t.me/VerityGlobal)

---

## License

MIT

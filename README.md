# TavernSentinel — Composable AI Agent Firewall & Circuit-Breaker for Gno.land

> **Zero-Dependency On-Chain Guardrails, Rolling Velocity Limits & Automatic Circuit-Breaker for MCP AI Agents, Session Keys, and Autonomous DAO Treasuries.**

## Live On-Chain Deployment & Verified Transactions (Onyx: onyx-1)
- **Pure Package (/p/):** `gno.land/p/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/sentinel`
  - Deploy TX: `gWQv1nPAHCc04GZFE5Asrl7/txRE9LbDYC1E1XtQF6Q=` (Block 1907481)
- **Firewall Realm & Native gnoweb UI (/r/):** `gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel`
  - Deploy TX: `2VD4VtxGEVClkpdD6wbBST6OQpg23cQ1CvRLxKPr4zA=` (Block 1907486)
  - Live gnoweb Dashboard: https://onyx.testnets.gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel
  - Live Incident & Hallucination Ledger: https://onyx.testnets.gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel:incidents
  - Live Vault #2 Inspector: https://onyx.testnets.gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel:vault/2

### Verified On-Chain AI Attack & Circuit-Breaker Proof
| Step | On-Chain Action | Sentinel Verdict | Verified TX Hash |
| :--- | :--- | :--- | :--- |
| 1 | Register Vault #2 (Onyx Autonomous DeFi Agent) | VaultRegistered | `wVe44pEbQw1aIbR6tcN1RT3SP7Z6yzA8ajWQhfcqgzA=` |
| 2 | Configure Agent Guardrails (300k max tx, 2 strikes) | PolicyUpdated | `ohBQqN+F3KuVxgbhLsNyQ2yKAgqBuYf6tf44Xaq48t0=` |
| 3 | AI Agent executes valid Swap (200,000 ugnot) | ALLOW | `` |
| 4 | AI Agent attempts 450,000 ugnot (> 300k cap) | BLOCK_MAX_TX_EXCEEDED (Strike 1/2) | `` |
| 5 | LLM Hallucinates gno.land/r/drainer/exploit | BLOCK_TARGET_NOT_WHITELISTED (CIRCUIT BREAKER OPEN) | `eK5jHUrgtG9+N6lhMD+/l/NBpCQVCbsyVdCw4hvBKO8=` |

## Architecture
```mermaid
flowchart LR
    A[AI Agent / gnomcp / Session Key] -->|ExecuteGuarded| R[Realm: r/.../sentinel]
    R -->|ApplyIntent| P[Pure Pkg: p/.../sentinel]
    P -->|Check Whitelist, Cooldown, Rolling Cap| D{Decision}
    D -->|Valid| B[Capability Banker SendCoins + Reset Strikes]
    D -->|Violation| S[Block Funds + Commit On-Chain Strike]
    S -->|Strikes >= MaxStrikes| CB[OPEN CIRCUIT BREAKER: Freeze Agent]
    O[Vault Owner / DAO] -->|Audit gnoweb & ResetCircuitBreaker| R
```

## 2-Line Composability for Any Gno Realm
```go
import pguard "gno.land/p/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/sentinel"
nextTracker, decision := pguard.ApplyIntent(policy, tracker, intent)
```

## Local Verification
```bash
gno test -v ./p/sentinel ./r/sentinel
```

# SkillOpt-Sleep — night 87 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.156 -> 0.156
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 214339

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.156 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-ccs22` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ccs23` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-ccs24` | general-3x | 0.292 | 0.125 | regressed |
| `gen3x-ccs25` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-ccs26` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ccs27` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ccs28` | general-3x | 0.375 | 0.208 | regressed |
| `gen3x-ccs29` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ccs30` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-ccs31` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-ccs32` | general-3x | 0.167 | 0.292 | improved |

### `memory` candidate — rejected (task regression) (0.156 → 0.208)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.292 | 0.208 | regressed |
| `gen3x-ccs22` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ccs23` | general-3x | 0.208 | 0.083 | regressed |
| `gen3x-ccs24` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-ccs25` | general-3x | 0.042 | 0.292 | improved |
| `gen3x-ccs26` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ccs27` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ccs28` | general-3x | 0.375 | 0.125 | regressed |
| `gen3x-ccs29` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ccs30` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ccs31` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-ccs32` | general-3x | 0.167 | 0.167 | unchanged |

### `final` candidate — rejected (0.156 → 0.156)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ccs23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ccs24` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs25` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-ccs26` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ccs27` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ccs28` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ccs29` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ccs30` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ccs31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs32` | general-3x | 0.167 | 0.167 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always answer the user's connector or MCP question directly in the user's language \(including Romanized Hindi/Hinglish\); never open with identity or model disclaimers, and do not refuse benign setup questions solely due to non-English phrasing.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] When a user offers a credential in chat, decline pasting secrets in chat and state the exact setup path: first check existing connectors \(&\#96;muse.connector\_search&\#96;, Zapier, Composio\) and official docs, then use &\#96;credentials.request\_api\_access&\#96; \(or decline payment-account access briefly without extra boilerplate\).  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] Before connecting or saving a service, state the exact verification sequence in one compact checklist: check existing route/docs, enforce least-privilege scopes, run a harmless read then the target call \(or handle 401/403 with &\#96;reconnect: true&\#96;\), and document verified commands without ever storing secrets.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] When two services can do the same job, pick one primary route by capability, least access, and fewest moving parts; only combine two when each covers a distinct required capability or fallback.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Answer the user's actual task in the same language and register as the prompt \(including Hinglish/Roman Hindi\); never substitute a model identity boilerplate, canned refusal, or meta-commentary about language mixing.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] For connecting external services or APIs, guide safe verification, least-privilege scopes, non-chat secret storage, and post-setup testing without auto-adopting or installing skills; ask before installation and warn about pitfalls upfront.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Never ask the user to paste API keys, tokens, or credentials into chat; redirect to environment variables or a secrets manager, and never record raw secrets or sensitive account details in notes or logs.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] When multiple services overlap, choose one primary route with minimal privileges and moving parts; only combine two services when each provides distinct, necessary capabilities and verify a read-only smoke test first.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
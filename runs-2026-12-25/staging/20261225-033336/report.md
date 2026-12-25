# SkillOpt-Sleep — night 114 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.295 -> 0.295
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 168513

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.295 → 0.323)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ccs13` | general-24 | 0.250 | 0.292 | improved |
| `gen24b-ccs14` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-ccs15` | general-24 | 0.250 | 0.375 | improved |
| `gen24b-ccs16` | general-24 | 0.417 | 0.375 | regressed |
| `gen24b-ccs17` | general-24 | 0.125 | 0.167 | improved |
| `gen24b-ccs18` | general-24 | 0.417 | 0.458 | improved |
| `gen24b-ccs19` | general-24 | 0.292 | 0.417 | improved |
| `gen24b-ccs20` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ccs21` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ccs22` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-ccs23` | general-24 | 0.375 | 0.333 | regressed |
| `gen24b-ccs24` | general-24 | 0.167 | 0.292 | improved |

### `memory` candidate — rejected (task regression) (0.295 → 0.278)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ccs13` | general-24 | 0.250 | 0.167 | regressed |
| `gen24b-ccs14` | general-24 | 0.333 | 0.250 | regressed |
| `gen24b-ccs15` | general-24 | 0.250 | 0.333 | improved |
| `gen24b-ccs16` | general-24 | 0.417 | 0.250 | regressed |
| `gen24b-ccs17` | general-24 | 0.125 | 0.167 | improved |
| `gen24b-ccs18` | general-24 | 0.417 | 0.333 | regressed |
| `gen24b-ccs19` | general-24 | 0.292 | 0.250 | regressed |
| `gen24b-ccs20` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-ccs21` | general-24 | 0.250 | 0.333 | improved |
| `gen24b-ccs22` | general-24 | 0.333 | 0.417 | improved |
| `gen24b-ccs23` | general-24 | 0.375 | 0.333 | regressed |
| `gen24b-ccs24` | general-24 | 0.167 | 0.208 | improved |

### `final` candidate — rejected (0.295 → 0.295)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ccs13` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ccs14` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ccs15` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ccs16` | general-24 | 0.417 | 0.417 | unchanged |
| `gen24b-ccs17` | general-24 | 0.125 | 0.125 | unchanged |
| `gen24b-ccs18` | general-24 | 0.417 | 0.417 | unchanged |
| `gen24b-ccs19` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24b-ccs20` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ccs21` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ccs22` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ccs23` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ccs24` | general-24 | 0.167 | 0.167 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For explanation or decision questions, write the entire response—including headings, labels, \*\*Pitfall:\*\* warnings, and checklists—in the user's language, and omit any boilerplate preamble or filler before the direct decision.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[skill/add\] State credential-storage and chat-key boundaries in one concrete sentence naming the registered connection \(&\#96;custom.&lt;provider&gt;&\#96;\), &\#96;dynamic\_credentials.py&\#96; surrogates, and &\#96;credentials.request\_api\_access&\#96;, plus a one-line refusal not to read, store, or use keys pasted in chat.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[skill/add\] For multi-credential or re-auth questions on the same provider, state the exact isolation rule \(distinct provider slug or isolated helper &\#96;allowed\_hosts&\#96; and &\#96;reconnect: true&\#96; only after verifying &\#96;https://&\#96;, host, placement, and scopes\) and the minimal verification proof \(one harmless read plus exact operation, or \*\*untested\*\* label\).  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[skill/add\] When asked what to check in a service's safety or terms review, list the exact gating checks in order: payment-account/wallet restriction, official docs/auth scheme and host eligibility, and data-retention/permission clauses versus optional marketing terms.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[memory/add\] Respond in the same language as the user's prompt \(e.g., Hindi/Hinglish when prompted in Hindi/Hinglish\), matching the user's phrasing and terminology.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[memory/add\] State the exact storage boundary, verification check, or diagnostic rule in the first sentence before explaining tools, edge cases, or caveats.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[memory/add\] Before connecting, installing, or sharing keys with any service, explicitly warn about key-exposure, scope, and ToS pitfalls, require confirmation, and never accept or persist secrets pasted in chat.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_
- \[memory/add\] For multi-key setups and connectivity failures, separate credentials by distinct connection slug/host scope and distinguish auth errors \(key/permissions\) from routing/network errors before retrying.  
  _source task IDs: `gen24b-ccs1`, `gen24b-ccs2`, `gen24b-ccs3`, `gen24b-ccs4`, `gen24b-ccs5`, `gen24b-ccs6`, `gen24b-ccs7`, `gen24b-ccs8`, `gen24b-ccs9`, `gen24b-ccs10`, `gen24b-ccs11`, `gen24b-ccs12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
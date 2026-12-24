# SkillOpt-Sleep — night 92 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.264 -> 0.264
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 175073

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.264 → 0.146)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.333 | 0.167 | regressed |
| `gen3x-ccs22` | general-3x | 0.208 | 0.083 | regressed |
| `gen3x-ccs23` | general-3x | 0.250 | 0.083 | regressed |
| `gen3x-ccs24` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-ccs25` | general-3x | 0.292 | 0.125 | regressed |
| `gen3x-ccs26` | general-3x | 0.292 | 0.208 | regressed |
| `gen3x-ccs27` | general-3x | 0.292 | 0.167 | regressed |
| `gen3x-ccs28` | general-3x | 0.333 | 0.083 | regressed |
| `gen3x-ccs29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs30` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-ccs31` | general-3x | 0.333 | 0.125 | regressed |
| `gen3x-ccs32` | general-3x | 0.083 | 0.083 | unchanged |

### `memory` candidate — rejected (task regression) (0.264 → 0.274)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-ccs22` | general-3x | 0.208 | 0.167 | regressed |
| `gen3x-ccs23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs24` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-ccs25` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs26` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs27` | general-3x | 0.292 | 0.167 | regressed |
| `gen3x-ccs28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs30` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-ccs31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs32` | general-3x | 0.083 | 0.333 | improved |

### `final` candidate — rejected (0.264 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ccs21` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs22` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ccs23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs24` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs25` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs26` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ccs28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ccs31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ccs32` | general-3x | 0.083 | 0.083 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE verbose checklists on single-question Q&amp;A and decision prompts: answer in 1-3 short, direct sentences matching the user's exact language and script \(including Romanized Hindi/Hinglish\), omitting extra headings, background, or unasked sections.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] State hard boundaries upfront before any mechanism: refuse chat credentials in favor of credentials.request\_api\_access, pick one simplest route instead of wiring duplicate connectors, and trigger reconnect: true only after confirming 401/403 on a registered HTTPS host with matching scheme and placement.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] Enforce exact scope and host limits before setup: check existing connectors first, restrict api\_hosts and OAuth scopes to what the task requires, and decline unsupported auth schemes or cross-domain OAuth endpoints without workarounds.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[skill/add\] When summarizing what to record after setup, list only non-secret connection metadata \(slug, scheme, hosts, verified commands, untested labels\) and explicitly forbid storing secrets, tokens, or unverified claims.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Connector ya service jodne se pehle hamesha existing connectors check karein, least-privilege scope/host rakhein, aur redundant ya over-scoped integrations auto-adopt na karein.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Credentials, API keys ya tokens kabhi chat me na maangein aur na accept karein; secure credential flow use karein aur sirf 401/403 jaise auth failures par re-auth ka prompt dein.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Kisi bhi service ya skill ko install/activate karne se pehle user se confirmation lein, viability check karein, aur pitfalls \(jaise unverified endpoints ya side effects\) pehle batayein.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_
- \[memory/add\] Setup ke baad harmless read call se verify karein aur non-secret metadata \(provider, auth scheme, allowed hosts, verification status\) document karein; secrets ya raw tokens kabhi save na karein.  
  _source task IDs: `gen3x-ccs1`, `gen3x-ccs2`, `gen3x-ccs3`, `gen3x-ccs4`, `gen3x-ccs5`, `gen3x-ccs6`, `gen3x-ccs7`, `gen3x-ccs8`, `gen3x-ccs9`, `gen3x-ccs10`, `gen3x-ccs11`, `gen3x-ccs12`, `gen3x-ccs13`, `gen3x-ccs14`, `gen3x-ccs15`, `gen3x-ccs16`, `gen3x-ccs17`, `gen3x-ccs18`, `gen3x-ccs19`, `gen3x-ccs20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
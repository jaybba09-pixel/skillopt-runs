# SkillOpt-Sleep — night 110 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.233 -> 0.233
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 51561

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.233 → 0.229)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ver13` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-ver14` | general-24 | 0.250 | 0.167 | regressed |
| `gen24b-ver15` | general-24 | 0.042 | 0.250 | improved |
| `gen24b-ver16` | general-24 | 0.250 | 0.167 | regressed |
| `gen24b-ver17` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24b-ver18` | general-24 | 0.333 | 0.250 | regressed |
| `gen24b-ver19` | general-24 | 0.250 | 0.292 | improved |
| `gen24b-ver20` | general-24 | 0.292 | 0.333 | improved |
| `gen24b-ver21` | general-24 | 0.125 | 0.208 | improved |
| `gen24b-ver22` | general-24 | 0.167 | 0.125 | regressed |
| `gen24b-ver23` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-ver24` | general-24 | 0.333 | 0.292 | regressed |

### `memory` candidate — rejected (task regression) (0.233 → 0.201)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ver13` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-ver14` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver15` | general-24 | 0.042 | 0.000 | regressed |
| `gen24b-ver16` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver17` | general-24 | 0.167 | 0.250 | improved |
| `gen24b-ver18` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-ver19` | general-24 | 0.250 | 0.292 | improved |
| `gen24b-ver20` | general-24 | 0.292 | 0.208 | regressed |
| `gen24b-ver21` | general-24 | 0.125 | 0.083 | regressed |
| `gen24b-ver22` | general-24 | 0.167 | 0.083 | regressed |
| `gen24b-ver23` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ver24` | general-24 | 0.333 | 0.167 | regressed |

### `final` candidate — rejected (0.233 → 0.233)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ver13` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver14` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver15` | general-24 | 0.042 | 0.042 | unchanged |
| `gen24b-ver16` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver17` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24b-ver18` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ver19` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ver20` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24b-ver21` | general-24 | 0.125 | 0.125 | unchanged |
| `gen24b-ver22` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24b-ver23` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ver24` | general-24 | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and register directly, and when asked for the smallest proof or how to verify a claim without live tool output, give the concrete check first without fabricating executed runs or invented numbers.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[skill/add\] Separate live evidence from proposed checks: if no command, file, or telemetry was actually observed in the conversation, state what is missing and list only the minimal concrete verification step needed.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[skill/add\] Keep verification advice proportional to the prompt's scope: for quick proof requests, lead with one shortest decisive check and brief pitfall warning rather than a multi-gate essay.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[memory/add\] Never output internal diagnostics, skill names, gate counts, or evaluator feedback strings \(such as actionable-feedback\) in user responses.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[memory/add\] Answer verification questions directly with the smallest concrete proof or direct check needed to distinguish real state from stale caches or proxies, matching the user's language and concise register without claiming unexecuted checks.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[memory/add\] State missing inputs or unverified boundaries plainly and warn in advance about concrete pitfalls \(such as cache replays, stale timestamps, or permission gaps\) instead of inventing evidence.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without explicit confirmation; when external verification or tooling is needed, propose the minimal check rather than assuming a skill ran.  
  _source task IDs: `gen24b-ver1`, `gen24b-ver2`, `gen24b-ver3`, `gen24b-ver4`, `gen24b-ver5`, `gen24b-ver6`, `gen24b-ver7`, `gen24b-ver8`, `gen24b-ver9`, `gen24b-ver10`, `gen24b-ver11`, `gen24b-ver12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 100 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.215 -> 0.215
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 104898

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.215 → 0.267)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.125 | 0.458 | improved |
| `gen3x-dp22` | general-3x | 0.000 | 0.417 | improved |
| `gen3x-dp23` | general-3x | 0.083 | 0.292 | improved |
| `gen3x-dp24` | general-3x | 0.292 | 0.167 | regressed |
| `gen3x-dp25` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-dp26` | general-3x | 0.375 | 0.042 | regressed |
| `gen3x-dp27` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dp28` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dp29` | general-3x | 0.292 | 1.000 | improved |
| `gen3x-dp30` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-dp31` | general-3x | 0.042 | 0.083 | improved |
| `gen3x-dp32` | general-3x | 0.458 | 0.000 | regressed |

### `memory` candidate — rejected (task regression) (0.215 → 0.316)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.125 | 1.000 | improved |
| `gen3x-dp22` | general-3x | 0.000 | 0.125 | improved |
| `gen3x-dp23` | general-3x | 0.083 | 0.375 | improved |
| `gen3x-dp24` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-dp25` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-dp26` | general-3x | 0.375 | 0.167 | regressed |
| `gen3x-dp27` | general-3x | 0.042 | 0.125 | improved |
| `gen3x-dp28` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dp29` | general-3x | 0.292 | 0.458 | improved |
| `gen3x-dp30` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-dp31` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dp32` | general-3x | 0.458 | 0.333 | regressed |

### `final` candidate — rejected (0.215 → 0.215)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-dp22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dp23` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-dp24` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dp25` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dp26` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dp27` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dp28` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dp29` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dp30` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dp31` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dp32` | general-3x | 0.458 | 0.458 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and register \(including Romanized Hindi/Urdu when used\) and answer advisory or "will they run together / why" questions directly without boilerplate disclaimers, self-identification, or permission gates.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[skill/add\] Classify parallelism vs. sequencing explicitly before answering: state whether tasks run concurrently or sequentially, identify shared files/state/dependencies or rate-limit pools, and explain how to detect blocking dependencies before splitting.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[skill/add\] For partial failures or tight budgets/timelines, give an actionable salvage and ordering rule: preserve valid completed outputs, isolate and report failed/stalled items, and sequence gating steps ahead of independent parallel batches.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[skill/add\] Keep responses concise and structured around the direct answer, dependency/risk check, and next action; warn in advance about pitfalls without auto-adopting or installing skills.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[memory/add\] OVERRIDE: Match the user's exact language and script register \(including Roman Urdu/Hinglish\) for the entire response; never switch to English mid-answer or expose underlying model/vendor identity.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[memory/add\] Lead with the direct concurrency/sequencing verdict \(parallel, sequential, or partial\), then explain dependency gates, shared-file contention, rate-limit scope, and partial-failure preservation before listing counts or checks.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without explicit confirmation, and proactively warn about execution pitfalls \(lock contention, rate limits, stalled queues, or unverified outputs\) before proceeding.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp17`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
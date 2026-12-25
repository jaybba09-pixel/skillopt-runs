# SkillOpt-Sleep — night 102 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.146 -> 0.146
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 79389

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.146 → 0.212)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.125 | regressed |
| `gen3x-fw22` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-fw23` | general-3x | 0.167 | 0.125 | regressed |
| `gen3x-fw24` | general-3x | 0.000 | 0.208 | improved |
| `gen3x-fw25` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-fw26` | general-3x | 0.083 | 0.125 | improved |
| `gen3x-fw27` | general-3x | 0.125 | 0.417 | improved |
| `gen3x-fw28` | general-3x | 0.167 | 0.125 | regressed |
| `gen3x-fw29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw30` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-fw31` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw32` | general-3x | 0.083 | 0.250 | improved |

### `memory` candidate — rejected (task regression) (0.146 → 0.219)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-fw22` | general-3x | 0.000 | 0.083 | improved |
| `gen3x-fw23` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-fw24` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-fw25` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-fw26` | general-3x | 0.083 | 0.208 | improved |
| `gen3x-fw27` | general-3x | 0.125 | 0.083 | regressed |
| `gen3x-fw28` | general-3x | 0.167 | 0.333 | improved |
| `gen3x-fw29` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-fw30` | general-3x | 0.208 | 0.000 | regressed |
| `gen3x-fw31` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-fw32` | general-3x | 0.083 | 0.208 | improved |

### `final` candidate — rejected (0.146 → 0.146)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-fw23` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-fw25` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw26` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw27` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-fw28` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw30` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw31` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw32` | general-3x | 0.083 | 0.083 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] State a single, unambiguous completion verdict upfront \(complete, partial/in-progress, blocked, or failed\) before presenting tradeoffs or next steps; never call work complete when tests, verification, syncs, or remaining parts are unfinished.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[skill/add\] Record known failures, rejections, blockers, and expiration pitfalls candidly in the closing report, naming exact artifacts or docs where they belong, without hedging or reframing a gate failure as success.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[skill/add\] Before closing out work, surface known pitfalls \(such as expiring credentials, drift, or regressions\) in advance and record them in a tracked handoff note rather than leaving them implicit.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] State a single, unambiguous completion verdict upfront \(complete, partial/in-progress, blocked, or failed\) before presenting tradeoffs or next steps; never call work complete when tests, verification, syncs, or remaining parts are unfinished.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] Record known failures, rejections, blockers, and expiration pitfalls candidly in the closing report, naming exact artifacts or docs where they belong, without hedging or reframing a gate failure as success.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] Before closing out work, surface known pitfalls \(such as expiring credentials, drift, or regressions\) in advance and record them in a tracked handoff note rather than leaving them implicit.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
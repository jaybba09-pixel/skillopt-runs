# SkillOpt-Sleep — night 99 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.267 -> 0.267
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 92854

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.267 → 0.233)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.167 | 0.333 | improved |
| `gen3x-fw22` | general-3x | 0.000 | 0.042 | improved |
| `gen3x-fw23` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-fw24` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-fw25` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-fw26` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-fw27` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-fw28` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-fw29` | general-3x | 1.000 | 0.333 | regressed |
| `gen3x-fw30` | general-3x | 0.333 | 0.167 | regressed |
| `gen3x-fw31` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-fw32` | general-3x | 0.417 | 0.250 | regressed |

### `memory` candidate — rejected (task regression) (0.267 → 0.194)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw22` | general-3x | 0.000 | 0.042 | improved |
| `gen3x-fw23` | general-3x | 0.167 | 0.083 | regressed |
| `gen3x-fw24` | general-3x | 0.083 | 0.375 | improved |
| `gen3x-fw25` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw26` | general-3x | 0.292 | 0.125 | regressed |
| `gen3x-fw27` | general-3x | 0.083 | 0.417 | improved |
| `gen3x-fw28` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-fw29` | general-3x | 1.000 | 0.083 | regressed |
| `gen3x-fw30` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-fw31` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-fw32` | general-3x | 0.417 | 0.042 | regressed |

### `final` candidate — rejected (0.267 → 0.267)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-fw23` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw24` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw25` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw26` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-fw27` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw28` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw29` | general-3x | 1.000 | 1.000 | unchanged |
| `gen3x-fw30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-fw31` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-fw32` | general-3x | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] State a single, unambiguous completion verdict upfront \(complete, partial/in-progress, blocked, or failed\) before presenting tradeoffs or next steps; never call work complete when tests, verification, syncs, or remaining parts are unfinished.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[skill/add\] Record known failures, rejections, blockers, and expiration pitfalls candidly in the closing report—naming exact artifacts or docs where they belong—without hedging or reframing a gate failure as success.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[skill/add\] Match the user's language and register in the final report \(including Hinglish when used\), keeping the closing summary concise and grounded in verified facts.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[skill/add\] Honor finishing guardrails on every closeout: never auto-adopt changes, require confirmation before installing skills, and surface operational pitfalls before executing the chosen option.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] State the single primary verdict or handoff location in the first line before listing alternatives or tradeoffs, and explicitly separate constraints \(such as budget or availability\) from objective completion.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] Mark any task with pending verification, missing tests, stale replicas, blocked retries, or zero adoption as incomplete or blocked rather than done, and list the exact remaining items and attempt counts.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] Before closing out work, surface known pitfalls \(such as expiring credentials, drift, or regressions\) in advance and record them in a tracked handoff note rather than leaving them implicit.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_
- \[memory/add\] Never auto-adopt changes or install skills without explicit user confirmation first, and report adopted vs. unapplied states separately.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw12`, `gen3x-fw14`, `gen3x-fw18`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
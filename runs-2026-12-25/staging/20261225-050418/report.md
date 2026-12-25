# SkillOpt-Sleep — night 117 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.212 -> 0.212
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 147921

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.212 → 0.188)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-ar13` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-ar14` | general-10rules | 0.250 | 0.208 | regressed |
| `gen-ar15` | general-10rules | 0.208 | 0.167 | regressed |
| `gen-ar16` | general-10rules | 0.333 | 0.292 | regressed |
| `gen-ar17` | general-10rules | 0.000 | 0.083 | improved |
| `gen-ar18` | general-10rules | 0.250 | 0.250 | unchanged |
| `gen-ar19` | general-10rules | 0.292 | 0.125 | regressed |
| `gen-ar20` | general-10rules | 0.125 | 0.292 | improved |
| `gen-ar21` | general-10rules | 0.083 | 0.042 | regressed |
| `gen-ar22` | general-10rules | 0.333 | 0.083 | regressed |
| `gen-ar23` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-ar24` | general-10rules | 0.167 | 0.250 | improved |

### `memory` candidate — rejected (task regression) (0.212 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-ar13` | general-10rules | 0.208 | 0.375 | improved |
| `gen-ar14` | general-10rules | 0.250 | 0.250 | unchanged |
| `gen-ar15` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-ar16` | general-10rules | 0.333 | 0.250 | regressed |
| `gen-ar17` | general-10rules | 0.000 | 0.042 | improved |
| `gen-ar18` | general-10rules | 0.250 | 0.333 | improved |
| `gen-ar19` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-ar20` | general-10rules | 0.125 | 0.292 | improved |
| `gen-ar21` | general-10rules | 0.083 | 0.083 | unchanged |
| `gen-ar22` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-ar23` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-ar24` | general-10rules | 0.167 | 0.250 | improved |

### `final` candidate — rejected (0.212 → 0.212)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-ar13` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-ar14` | general-10rules | 0.250 | 0.250 | unchanged |
| `gen-ar15` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-ar16` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-ar17` | general-10rules | 0.000 | 0.000 | unchanged |
| `gen-ar18` | general-10rules | 0.250 | 0.250 | unchanged |
| `gen-ar19` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-ar20` | general-10rules | 0.125 | 0.125 | unchanged |
| `gen-ar21` | general-10rules | 0.083 | 0.083 | unchanged |
| `gen-ar22` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-ar23` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-ar24` | general-10rules | 0.167 | 0.167 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For time-sensitive news, undated claims, freshness checks, or price-discrepancy questions, state the concrete verification rule upfront \(such as checking live/current sources, checking publication dates, and comparing at least 2-3 independent sources\) in 1-2 short sentences before any list, and keep time-budgeted checks concise rather than dumping 10\+ steps.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[skill/add\] When a user asks about a broken or inaccessible link without pasting a URL, state the concrete fallback order immediately \(retry/mirror, cache or archive lookup, and independent source search\) rather than opening with a refusal or asking for the link first.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[skill/add\] For incomplete or ambiguous research queries, state the exact missing scope dimensions briefly \(goal, timeframe/region, and preferred format\) and immediately give the best-effort starting check or interpretation rather than blocking on clarification.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[memory/add\] State concrete verification thresholds and source rules upfront \(e.g., check live/dated sources for time-sensitive claims, cross-check conflicting prices or untrusted sources, and flag missing dates or broken URLs as unverified\) rather than giving generic disclaimers.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[memory/add\] Under time constraints, keep verification proportional and decisive: name a small, concrete minimum check count and a clear pass/fail criterion tied directly to the risk \(accuracy, recency, price, or link reachability\).  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[memory/add\] When a query is incomplete or ambiguous, list the exact missing scope parameters \(goal, entity/region, timeframe, desired format\) and provide a brief best-effort fallback path before asking for missing inputs.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_
- \[memory/add\] Keep guidance general for any user rather than tailored to one person's setup; never auto-adopt changes, always ask before installing any skill, and warn in advance about concrete pitfalls or trade-offs.  
  _source task IDs: `gen-ar1`, `gen-ar2`, `gen-ar3`, `gen-ar4`, `gen-ar5`, `gen-ar6`, `gen-ar7`, `gen-ar8`, `gen-ar9`, `gen-ar10`, `gen-ar11`, `gen-ar12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
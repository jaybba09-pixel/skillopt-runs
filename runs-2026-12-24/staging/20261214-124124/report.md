# SkillOpt-Sleep — night 65 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.806 -> 0.806
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 298223

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.806 → 0.139)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-ep11` | — | 0.417 | 0.333 | regressed |
| `hard5-ep12` | — | 0.417 | 0.250 | regressed |
| `hard5-ep13` | — | 1.000 | 0.000 | regressed |
| `hard5-ep14` | — | 1.000 | 0.000 | regressed |
| `hard5-ep15` | — | 1.000 | 0.000 | regressed |
| `hard5-ep16` | — | 1.000 | 0.250 | regressed |

### `memory` candidate — rejected (task regression) (0.806 → 0.528)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-ep11` | — | 0.417 | 0.417 | unchanged |
| `hard5-ep12` | — | 0.417 | 0.333 | regressed |
| `hard5-ep13` | — | 1.000 | 0.417 | regressed |
| `hard5-ep14` | — | 1.000 | 1.000 | unchanged |
| `hard5-ep15` | — | 1.000 | 1.000 | unchanged |
| `hard5-ep16` | — | 1.000 | 0.000 | regressed |

### `final` candidate — rejected (0.806 → 0.806)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-ep11` | — | 0.417 | 0.417 | unchanged |
| `hard5-ep12` | — | 0.417 | 0.417 | unchanged |
| `hard5-ep13` | — | 1.000 | 1.000 | unchanged |
| `hard5-ep14` | — | 1.000 | 1.000 | unchanged |
| `hard5-ep15` | — | 1.000 | 1.000 | unchanged |
| `hard5-ep16` | — | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For decision or checkpoint questions, OVERRIDE narration and ledger presentation if they displace the answer: respond directly in no more than 120 words, with complete sentences, the governing condition, immediate next action, and a one-line \*\*Pitfall\*\* warning; put any ledger afterward.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[skill/add\] For failed-step questions, explicitly cover \*\*Diagnose / Retry / Stop\*\*: state what evidence to inspect without inventing a root cause; retry only after diagnosis supports a safe corrective action, then rerun the checkpoint; after 2 cumulative failures on that step, or any higher count, stop retries and subsequent tasks, report the evidence, identify pending work, and await user direction. Warn against blind retries.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[skill/add\] For work discovered outside the approved plan, default to recording it in the later/scope-change list and preserve the current task and checkpoint; perform it immediately only with explicit user approval of that scope change. State both the default and exception, and warn that unapproved fixes create scope drift and may invalidate checkpoints.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[skill/add\] Mirror the user's language and preserve supplied identifiers exactly; finish with an unambiguous status of what is stopped, pending, blocked, or conditional on approval, and never end with a trailing fragment.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[memory/add\] For plan/status requests, mirror the user's language and lead with an unambiguous \*\*Decision\*\*, then give compact \*\*Evidence/Diagnosis\*\*, \*\*Next actions\*\*, \*\*Retry/Stop/Resume\*\*, and \*\*Risks/Scope\*\* sections as applicable. Answer every part of the question; a status update or ledger alone is not a complete plan.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[memory/add\] For failure, retry, or queue plans, identify the failed gate, separate observed evidence from hypothesized cause, and name the next diagnostic action. Compare attempts already used with the supplied plan's retry/stop limits, never invent thresholds, and state the exact stop trigger, queued-work blocking rule, and evidence required to resume.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[memory/add\] When additional work is discovered mid-task, explicitly choose immediate handling versus scope-change logging. Default to logging the issue with evidence and impact while preserving the current task and acceptance criteria; do not implement it without separate approval. If it blocks the current task, identify that dependency and stop at the affected gate instead.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_
- \[memory/add\] Operational plans must warn in advance about likely pitfalls and include a rollback or recovery path. Clearly distinguish proposed actions from completed work, and never install or adopt a skill without explicit prior user approval.  
  _source task IDs: `hard5-ep5`, `hard5-ep6`, `hard5-ep9`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
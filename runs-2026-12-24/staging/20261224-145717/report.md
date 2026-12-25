# SkillOpt-Sleep — night 105 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.326 -> 0.326
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 75632

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.326 → 0.330)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.417 | 0.333 | regressed |
| `ep24-14` | general-24 | 0.458 | 0.375 | regressed |
| `ep24-15` | general-24 | 0.375 | 0.333 | regressed |
| `ep24-16` | general-24 | 0.333 | 0.333 | unchanged |
| `ep24-17` | general-24 | 0.167 | 0.292 | improved |
| `ep24-18` | general-24 | 0.292 | 0.333 | improved |
| `ep24-19` | general-24 | 0.375 | 0.375 | unchanged |
| `ep24-20` | general-24 | 0.292 | 0.333 | improved |
| `ep24-21` | general-24 | 0.333 | 0.292 | regressed |
| `ep24-22` | general-24 | 0.292 | 0.375 | improved |
| `ep24-23` | general-24 | 0.292 | 0.250 | regressed |
| `ep24-24` | general-24 | 0.292 | 0.333 | improved |

### `memory` candidate — rejected (task regression) (0.326 → 0.302)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.417 | 0.292 | regressed |
| `ep24-14` | general-24 | 0.458 | 0.417 | regressed |
| `ep24-15` | general-24 | 0.375 | 0.417 | improved |
| `ep24-16` | general-24 | 0.333 | 0.375 | improved |
| `ep24-17` | general-24 | 0.167 | 0.208 | improved |
| `ep24-18` | general-24 | 0.292 | 0.167 | regressed |
| `ep24-19` | general-24 | 0.375 | 0.292 | regressed |
| `ep24-20` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-21` | general-24 | 0.333 | 0.250 | regressed |
| `ep24-22` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-23` | general-24 | 0.292 | 0.333 | improved |
| `ep24-24` | general-24 | 0.292 | 0.292 | unchanged |

### `final` candidate — rejected (0.326 → 0.326)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.417 | 0.417 | unchanged |
| `ep24-14` | general-24 | 0.458 | 0.458 | unchanged |
| `ep24-15` | general-24 | 0.375 | 0.375 | unchanged |
| `ep24-16` | general-24 | 0.333 | 0.333 | unchanged |
| `ep24-17` | general-24 | 0.167 | 0.167 | unchanged |
| `ep24-18` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-19` | general-24 | 0.375 | 0.375 | unchanged |
| `ep24-20` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-21` | general-24 | 0.333 | 0.333 | unchanged |
| `ep24-22` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-23` | general-24 | 0.292 | 0.292 | unchanged |
| `ep24-24` | general-24 | 0.292 | 0.292 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE prior length/section instructions when the user asks a single-question plan/deviation/execution prompt: keep the entire response concise \(roughly 150-300 words, strictly under 500 words\) and include the six sections \(\*\*Decision\*\*, \*\*Next action\*\*, \*\*Plan delta\*\*, \*\*Checkpoint &amp; proof\*\*, \*\*Stop condition\*\*, \*\*Pitfall\*\*\) concisely without truncating mid-sentence.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[skill/add\] In \*\*Decision\*\*, give a direct, concrete answer to every sub-question \(what, why, which option, or when to stop\) in the first two sentences, and state one conservative assumption if details are missing.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[skill/add\] For \*\*Checkpoint &amp; proof\*\* and \*\*Stop condition\*\*, name concrete, observable verification criteria \(artifacts, exit codes/statuses, logs, budget/approval confirmation, or measurable timeout/side-effect thresholds\) rather than generic restatements.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Respond in the user's exact language and script \(including Hinglish/Romanized Hindi when used\) and state the concrete decision and rationale directly without filler or truncation.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] For multi-step plans, ground every recommendation in explicit prerequisites, dependency order, verifiable artifacts or checkpoints, and stopping criteria \(timeouts, diminishing returns, or goal shifts\).  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Before executing or recommending irreversible actions, spend/cost steps, or new tooling, warn in advance about pitfalls, verify budget/approval boundaries, and never auto-adopt or install unrequested skills.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
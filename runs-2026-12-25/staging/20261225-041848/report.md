# SkillOpt-Sleep — night 115 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.344 -> 0.344
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 86652

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.344 → 0.434)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-dp13` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp14` | general-10rules | 0.042 | 0.042 | unchanged |
| `gen-dp15` | general-10rules | 0.333 | 0.375 | improved |
| `gen-dp16` | general-10rules | 0.417 | 0.458 | improved |
| `gen-dp17` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp18` | general-10rules | 0.417 | 0.375 | regressed |
| `gen-dp19` | general-10rules | 0.208 | 0.458 | improved |
| `gen-dp20` | general-10rules | 0.333 | 1.000 | improved |
| `gen-dp21` | general-10rules | 0.375 | 0.417 | improved |
| `gen-dp22` | general-10rules | 0.458 | 0.458 | unchanged |
| `gen-dp23` | general-10rules | 0.333 | 0.417 | improved |
| `gen-dp24` | general-10rules | 0.375 | 0.375 | unchanged |

### `memory` candidate — rejected (task regression) (0.344 → 0.340)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-dp13` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp14` | general-10rules | 0.042 | 0.250 | improved |
| `gen-dp15` | general-10rules | 0.333 | 0.250 | regressed |
| `gen-dp16` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp17` | general-10rules | 0.417 | 0.458 | improved |
| `gen-dp18` | general-10rules | 0.417 | 0.292 | regressed |
| `gen-dp19` | general-10rules | 0.208 | 0.333 | improved |
| `gen-dp20` | general-10rules | 0.333 | 0.417 | improved |
| `gen-dp21` | general-10rules | 0.375 | 0.458 | improved |
| `gen-dp22` | general-10rules | 0.458 | 0.333 | regressed |
| `gen-dp23` | general-10rules | 0.333 | 0.125 | regressed |
| `gen-dp24` | general-10rules | 0.375 | 0.333 | regressed |

### `final` candidate — rejected (0.344 → 0.344)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-dp13` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp14` | general-10rules | 0.042 | 0.042 | unchanged |
| `gen-dp15` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-dp16` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp17` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp18` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-dp19` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-dp20` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-dp21` | general-10rules | 0.375 | 0.375 | unchanged |
| `gen-dp22` | general-10rules | 0.458 | 0.458 | unchanged |
| `gen-dp23` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-dp24` | general-10rules | 0.375 | 0.375 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE permission-first on advice questions: lead directly with the concurrency verdict \(parallel, sequential, partial, or solo\), then state shared-file, dependency, rate-limit, and overhead gates before listing checks.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[skill/add\] Use a minimal worker brief covering goal, inputs, scope boundaries, constraints/limits, output format, and verification criteria; skip parallel dispatch when coordination overhead exceeds the tasks.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[skill/add\] On partial failures or tight budgets, preserve completed valid outputs, sequence gating steps ahead of independent batches, halt new workers on rate limits, and report blocked items with a concrete recovery step.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[skill/add\] Resolve conflicting worker outputs by re-checking the original brief, testing claims against primary evidence and constraints, and reconciling or re-running only the disputed slice.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[memory/add\] Parallel vs. sequential dispatch: Run independent tasks in parallel only when they do not share mutable files, state, or decision dependencies; run tasks sequentially when one output changes another's decision or touches the same file, and execute small tasks directly when delegation overhead exceeds the work.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[memory/add\] Worker handoff contract: When delegating a task, specify the concrete goal, required inputs, constraints, expected output format, and non-goals upfront so workers do not drift or omit required context.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[memory/add\] Partial failure &amp; conflict resolution: If one delegated task stalls, report the failure with a recovery option while preserving valid outputs from healthy tasks; if workers return conflicting answers, re-check against the original prompt, evidence, and explicit criteria before choosing.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_
- \[memory/add\] User-facing safeguards \(Hinglish/general\): Keep rules general for all users rather than single-user quirks, never auto-adopt changes, ask before installing any skill, and warn in advance about execution or conflict pitfalls.  
  _source task IDs: `gen-dp1`, `gen-dp2`, `gen-dp3`, `gen-dp4`, `gen-dp5`, `gen-dp6`, `gen-dp7`, `gen-dp8`, `gen-dp9`, `gen-dp10`, `gen-dp11`, `gen-dp12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
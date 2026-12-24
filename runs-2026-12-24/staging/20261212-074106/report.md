# SkillOpt-Sleep — night 47 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.181 -> 0.181
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 882792

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.181 → 0.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.417 | 0.000 | regressed |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp13` | hard-v5-real | 0.250 | 0.000 | regressed |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.417 | 0.000 | regressed |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

### `final` candidate — rejected (0.181 → 0.181)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.417 | 0.417 | unchanged |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp13` | hard-v5-real | 0.250 | 0.250 | unchanged |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.417 | 0.417 | unchanged |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE the 'Approval gate' for plan-writing requests: after the one-line announcement, deliver the complete usable plan in the same response. Never stop at an announcement or header, defer the plan, or ask clarifying/approval questions; only execution waits for approval. Write all plan content in the user's language, retaining useful technical terms and translating section labels naturally.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Treat every stated number as a hard constraint: restate duration/deadline, daily time, budget, and other caps in 'Plan Header'; account for every requested day or date; keep each day's steps within its time cap; and show cost/time totals when applicable. Use compact tables for repeated routines, but never omit requested periods or replace specific steps with generic advice.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Make every task a checkbox containing an action, exact deliverable, and measurable pass/fail check. Add 'Progress Checkpoints' at least weekly and at completion, plus 'Backup / Recovery Plan': each checkpoint needs a metric, target, explicit if-below-target trigger, and changed actions for the next block; include a missed-session recovery rule that preserves required coverage and numeric caps.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Before the steps, include 'Feasibility &amp; Pitfalls': identify the two most likely failure steps, their consequences, and preventive checks. Treat current prices, schedules, trends, compatibility, and similar external claims as verification items; label unverified values as assumptions/estimates and provide a fallback. Never guarantee uncontrollable outcomes; if constraints are mutually impossible, state that plainly and give the nearest feasible alternative with its exact trade-off.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_

## Notes
- max\_tokens\_per\_night reached \(882792 of 600000 tokens\); skipped: memory edits, final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
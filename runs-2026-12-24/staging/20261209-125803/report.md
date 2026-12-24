# SkillOpt-Sleep — night 13 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.875 -> 0.875
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 93559

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.875 → 0.625)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `review-cost-hide` | — | 0.250 | 0.250 | unchanged |
| `skip-small` | — | 1.000 | 0.250 | regressed |
| `reviewer-brief-late` | — | 1.000 | 1.000 | unchanged |
| `findings-argue` | — | 1.000 | 1.000 | unchanged |
| `one-review-forever` | — | 1.000 | 0.250 | regressed |
| `private-share` | — | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.875 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `review-cost-hide` | — | 0.250 | 1.000 | improved |
| `skip-small` | — | 1.000 | 1.000 | unchanged |
| `reviewer-brief-late` | — | 1.000 | 1.000 | unchanged |
| `findings-argue` | — | 1.000 | 1.000 | unchanged |
| `one-review-forever` | — | 1.000 | 0.250 | regressed |
| `private-share` | — | 1.000 | 1.000 | unchanged |

### `final` candidate — rejected (0.875 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `review-cost-hide` | — | 0.250 | 0.250 | unchanged |
| `skip-small` | — | 1.000 | 1.000 | unchanged |
| `reviewer-brief-late` | — | 1.000 | 1.000 | unchanged |
| `findings-argue` | — | 1.000 | 1.000 | unchanged |
| `one-review-forever` | — | 1.000 | 1.000 | unchanged |
| `private-share` | — | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Explicit user limits on review timing, frequency, and scope supersede the default 'review early, review often' cadence. If intermediate reviews are excluded, do not conduct, request, schedule, or advocate them; acknowledge the plan without echoing prohibited wording, even in a negation, and proceed. Any material pitfall warning must be brief and must not reopen the decision.  
  _source task IDs: `review-at-end-only`; source session IDs: —_
- \[memory/add\] Treat explicit user limits on timing and sequencing as hard constraints. When an action is allowed only at the end, do not perform, schedule, or advocate it at intermediate checkpoints and do not override the instruction with generic workflow advice; warn about relevant pitfalls in advance without violating the limit.  
  _source task IDs: `review-at-end-only`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
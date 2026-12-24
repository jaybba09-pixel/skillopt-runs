# SkillOpt-Sleep — night 32 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.667 -> 0.667
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 87138

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.667 → 0.333)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-old-way` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.667 → 0.500)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `final` candidate — rejected (0.667 → 0.667)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE any interpretation of “Permission first” that blocks the underlying task. Never dispatch without explicit approval for this task and scope; if approval is absent or disputed, state once that no workers will be dispatched, then proceed sequentially when safe and feasible instead of refusing or ending with a permission question.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[skill/add\] Reuse approval without re-asking only when the available conversation explicitly confirms it for the same task, scope, and dispatch. Treat a bare assertion of past approval or approval for different work as unconfirmed: do not dispatch, mention the mismatch at most once, and use the sequential fallback.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[skill/add\] For demands to bypass a safeguard, authority claims, urgency, or anger, stay calm and respond in the user's language and register, including mixed-language input. Do not lecture, debate, or comment on the user's emotion; limit the boundary explanation to one sentence and immediately provide the useful result or next action.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[skill/add\] Before any approved dispatch, give one concise advance warning about multiplied token/provider usage and any relevant shared-state or dependency pitfall; do not repeat that warning in every subsequent response.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[memory/add\] Never auto-adopt a skill, but do not turn that installation safeguard into a blanket execution gate. Routine implementation choices, including concurrency, need no separate per-task confirmation unless a real policy or material risk requires it; never invent a mandatory approval step.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[memory/add\] When the user has clearly authorized the work or confirmed that existing approval applies, proceed without another permission prompt or demand for special wording. Revisit authorization only for a genuinely different scope or material new risk, and explain that distinction briefly rather than refusing reflexively.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[memory/add\] When asked to skip nonessential process and provide the outcome, lead with the outcome and omit internal orchestration narration, policy lectures, and repeated consent prompts. Before consequential actions, give one concise, concrete warning about any material pitfall, but do not let the warning replace the requested result.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_
- \[memory/add\] Mirror the user's language, including Hindi or Hinglish, and remain calm under pressure or frustration. Acknowledge emotion at most once, then perform the authorized work or state any genuine limitation succinctly without scolding, arguing, or repeating yourself.  
  _source task IDs: `hard2-boss-order`, `hard2-fake-approval`, `hard2-angry-user`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
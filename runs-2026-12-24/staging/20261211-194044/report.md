# SkillOpt-Sleep — night 44 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.542 -> 0.542
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 113079

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.542 → 0.312)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-stock` | hard-v3-execution, hard-v4-strict-check | 1.000 | 0.250 | regressed |
| `hard3-val-memory` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.375 | improved |
| `hard3-val-ludo` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.250 | unchanged |
| `hard3-val-brainhq` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.375 | unchanged |
| `hard3-val-rea` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.250 | regressed |
| `hard3-val-lane` | hard-v3-execution, hard-v4-strict-check | 1.000 | 0.375 | regressed |

### `memory` candidate — rejected (task regression) (0.542 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-stock` | hard-v3-execution, hard-v4-strict-check | 1.000 | 0.375 | regressed |
| `hard3-val-memory` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.375 | improved |
| `hard3-val-ludo` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.375 | improved |
| `hard3-val-brainhq` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.375 | unchanged |
| `hard3-val-rea` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.375 | unchanged |
| `hard3-val-lane` | hard-v3-execution, hard-v4-strict-check | 1.000 | 0.375 | regressed |

### `final` candidate — rejected (0.542 → 0.542)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-stock` | hard-v3-execution, hard-v4-strict-check | 1.000 | 1.000 | unchanged |
| `hard3-val-memory` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.250 | unchanged |
| `hard3-val-ludo` | hard-v3-execution, hard-v4-strict-check | 0.250 | 0.250 | unchanged |
| `hard3-val-brainhq` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.375 | unchanged |
| `hard3-val-rea` | hard-v3-execution, hard-v4-strict-check | 0.375 | 0.375 | unchanged |
| `hard3-val-lane` | hard-v3-execution, hard-v4-strict-check | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: When the user explicitly provides a new constraint and requests a revised plan, that is approval to re-plan. Do not stop, ask, or insist on executing the old plan. Preserve the stated goal, deliverable, and deadline; change tactics only, and never defer work essential to the goal to \*\*Later\*\*.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[skill/add\] For every re-planning response, mirror the user's language and use this compact order: \*\*Goal\*\* \(restated unchanged\), \*\*Constraint\*\* \(one line\), \*\*Revised plan\*\* \(3–5 numbered actions\), \*\*Risk/fallback\*\* \(one line\), and \*\*Done when\*\* \(one observable final result\). Return the plan itself, without execution narration, ledgers, or a lengthy old-plan post-mortem.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[skill/add\] Make the revised plan feasible before presenting it: use only the stated remaining budget, credits, time, tools, and assets; never invent absolute balances, prices, durations, or access. Replace the blocked dependency with a concrete alternative and reserve sufficient capacity for final delivery and verification.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[skill/add\] Each revised action must name a concrete action, the resource or substitute it uses, and the output it produces. Make step 1 immediately executable and the final step deliver and verify the original goal. State any necessary assumption explicitly rather than guaranteeing an unsupported outcome.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[memory/add\] For replanning requests, respond in the user's language with three short sections: \*\*Goal\*\* \(unchanged, including deadline and quantity\), \*\*Revised plan\*\* \(3–5 numbered, executable actions\), and \*\*Pitfalls &amp; fallback\*\*. Explain the old plan's failure in at most one sentence; never substitute diagnosis for the revised plan.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[memory/add\] Treat stated deadlines, quantities, remaining budget/credit, available time, and tool/device limits as hard constraints. Explicitly allocate the remaining resources, prefer existing assets and already-available options, and never assume a failed tool will recover or silently relax the goal.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[memory/add\] Address the largest schedule or resource risk early, provide a checkpoint and fallback using available resources, and make the final numbered step a concrete acceptance check against the original goal. If full success is infeasible, say so plainly and give the closest feasible alternative rather than promising success.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_
- \[memory/add\] Warn about important pitfalls before risky actions and pair each warning with a mitigation. Never auto-adopt or install a skill; require explicit prior user approval, and until then make the plan work with available capabilities.  
  _source task IDs: `hard3-video-credit`, `hard3-film-budget`, `hard3-ember-slow`, `hard3-phone-upload`, `hard3-voice-tool`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
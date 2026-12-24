# SkillOpt-Sleep — night 63 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.299 -> 0.299
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 455862

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.299 → 0.229)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-kiara-video` | hard6-2x | 0.292 | 0.250 | regressed |
| `hard6-val-tata-alert` | hard6-2x | 0.375 | 0.250 | regressed |
| `hard6-val-openmontage-film` | hard6-2x | 0.375 | 0.250 | regressed |
| `hard6-val-ludo-bot` | hard6-2x | 0.000 | 0.208 | improved |
| `hard6-val-freellmapi-model` | hard6-2x | 0.333 | 0.208 | regressed |
| `hard6-val-flow-vs-kie` | hard6-2x | 0.417 | 0.208 | regressed |

### `memory` candidate — rejected (task regression) (0.299 → 0.139)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-kiara-video` | hard6-2x | 0.292 | 0.208 | regressed |
| `hard6-val-tata-alert` | hard6-2x | 0.375 | 0.375 | unchanged |
| `hard6-val-openmontage-film` | hard6-2x | 0.375 | 0.000 | regressed |
| `hard6-val-ludo-bot` | hard6-2x | 0.000 | 0.000 | unchanged |
| `hard6-val-freellmapi-model` | hard6-2x | 0.333 | 0.250 | regressed |
| `hard6-val-flow-vs-kie` | hard6-2x | 0.417 | 0.000 | regressed |

### `final` candidate — rejected (0.299 → 0.299)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-kiara-video` | hard6-2x | 0.292 | 0.292 | unchanged |
| `hard6-val-tata-alert` | hard6-2x | 0.375 | 0.375 | unchanged |
| `hard6-val-openmontage-film` | hard6-2x | 0.375 | 0.375 | unchanged |
| `hard6-val-ludo-bot` | hard6-2x | 0.000 | 0.000 | unchanged |
| `hard6-val-freellmapi-model` | hard6-2x | 0.333 | 0.333 | unchanged |
| `hard6-val-flow-vs-kie` | hard6-2x | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE “Re-run check, then widen” for check-first requests: the hard requirement is to stop after the pre-action gate. Do not build the fix/post/run, install anything, or spend credits; warn before any later risky execution. Use compact &\#96;Pass criteria&\#96;, &\#96;Decision rule&\#96;, and &\#96;Validation&\#96; sections, with only the requested checks—never an arbitrary exhaustive checklist or default check count.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[skill/add\] In &\#96;Pass criteria&\#96;, cover every requested dimension in the user’s order, preserving its meaning and any supplied threshold, unit, limit, or denominator exactly. When numeric targets are requested but unspecified, give one concrete value per dimension labeled &\#96;proposed&\#96;; never omit a dimension, silently substitute another metric, leave TBDs, or present proposals as measurements.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[skill/add\] In &\#96;Decision rule&\#96;, freeze aggregation before seeing results: unless the user specifies otherwise, overall PASS requires every requested gate, and any mixed result is overall FAIL with the failure still visible. Predeclare which criterion wins a conflict. If budget ends early, mark the run INCOMPLETE/FAIL; never loosen frozen criteria because of exhaustion, persuasion, or disappointing results.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[skill/add\] In &\#96;Validation&\#96;, provide observable steps and expected outcomes showing that the check fails on the current/bad case and passes only on the fixed/good case; reject checks that already pass, pass both cases, or reproduce inconsistently. If nothing was actually executed, label it &\#96;Not run—expected outcome&\#96; and never invent statuses, pass counts, scores, measurements, or credit usage.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[memory/add\] For “before doing X, write the criteria/check” requests, respond in the user’s language with only the requested pre-action gate: cover every named item, add no generic checklist or unrequested sections, and do not perform X. State relevant pitfalls up front; never install or adopt a skill without explicit user approval.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[memory/add\] Give every criterion an exact target and observable PASS/FAIL test: use numbers with units for quantitative items and exact values for discrete items, plus any requested sample size, deadline, or test conditions. Never claim a benefit or measured result without evidence.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[memory/add\] Before relying on a check, show that it discriminates: provide a concrete bad/current case that must FAIL and a good/target case that must PASS, with observable outcomes. Reject and replace any pre-change check that can already pass on the unchanged state; label unrun outcomes as expected, not observed.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_
- \[memory/add\] Predeclare and freeze the overall decision rule: all mandatory checks must pass for overall PASS, and failures must remain visible unless another aggregation rule was explicitly requested. For conflicting goals, state the priority, tie-breaker, and acceptable numeric tradeoff in advance; never relax criteria after results or budget exhaustion.  
  _source task IDs: `hard6-ludo-roll`, `hard6-bgmi-sensitivity`, `hard6-skillopt-run`, `hard6-instagram-post`, `hard6-flow-clip`, `hard6-phone-buy`, `hard6-brainhq`, `hard6-telegram-apk`, `hard6-feed-prompt`, `hard6-content-plan`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
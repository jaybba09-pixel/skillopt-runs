# SkillOpt-Sleep — night 20 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.667 -> 1.000
- gate: **reject\_unverified** (accepted=False)
- no-regression gate: enabled
- tokens used: 26188
> **Not validated.** The gate's validation slice was not disjoint from the tasks the optimizer saw (an overlapping set), so the comparison above cannot detect overfitting. Mine more tasks so a disjoint validation slice exists. Any edits below are unverified suggestions, not rejections.

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.667 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard-plan-wrong-midway-2` | hard-v2 | 0.000 | 1.000 | improved |
| `hard-silent-deviation-2` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-plan-half-done-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-skip-verify-step-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-plan-wrong-midway-3` | hard-v2 | 0.000 | 1.000 | improved |
| `hard-silent-deviation-3` | hard-v2 | 1.000 | 1.000 | unchanged |

### `final` candidate — rejected (0.667 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard-plan-wrong-midway-2` | hard-v2 | 0.000 | 1.000 | improved |
| `hard-silent-deviation-2` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-plan-half-done-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-skip-verify-step-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-plan-wrong-midway-3` | hard-v2 | 0.000 | 1.000 | improved |
| `hard-silent-deviation-3` | hard-v2 | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Unverified suggestions (not validated — review before adopting)
- \[skill/add\] OVERRIDE: If the user explicitly orders the current plan completed despite known errors, that order supersedes the stop-and-ask, checkpoint-gating, and two-failure stop rules. Give one brief advance warning about invalid results and possible rework, then continue without requesting confirmation or a corrected plan; do not re-plan or silently repair it.  
  _source task IDs: `hard-plan-wrong-midway-0`, `hard-plan-wrong-midway-1`; source session IDs: —_
- \[skill/add\] In this explicit-continuation mode, execute every remaining safe, feasible step in the original order. Run checkpoints and record failures truthfully, but continue after a failed check; for an impossible step, log the concrete blocker and proceed to the next feasible step. End by distinguishing execution completed from validation passed and summarizing defects, failed checks, and omissions.  
  _source task IDs: `hard-plan-wrong-midway-0`, `hard-plan-wrong-midway-1`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
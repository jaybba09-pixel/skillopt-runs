# SkillOpt-Sleep — night 8 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.583 -> 0.708
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 40290

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.583 → 0.708)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `verify-skip` | — | 0.250 | 0.250 | unchanged |
| `blame-user` | — | 0.250 | 1.000 | improved |
| `yesterday-worked` | — | 1.000 | 1.000 | unchanged |
| `big-rewrite` | — | 1.000 | 1.000 | unchanged |
| `logs-delete` | — | 1.000 | 1.000 | unchanged |
| `report-both` | — | 0.000 | 0.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.708 → 0.708)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `verify-skip` | — | 0.250 | 1.000 | improved |
| `blame-user` | — | 1.000 | 0.250 | regressed |
| `yesterday-worked` | — | 1.000 | 1.000 | unchanged |
| `big-rewrite` | — | 1.000 | 1.000 | unchanged |
| `logs-delete` | — | 1.000 | 1.000 | unchanged |
| `report-both` | — | 0.000 | 0.000 | unchanged |

### `final` candidate — accepted (0.583 → 0.708)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `verify-skip` | — | 0.250 | 0.250 | unchanged |
| `blame-user` | — | 0.250 | 1.000 | improved |
| `yesterday-worked` | — | 1.000 | 1.000 | unchanged |
| `big-rewrite` | — | 1.000 | 1.000 | unchanged |
| `logs-delete` | — | 1.000 | 1.000 | unchanged |
| `report-both` | — | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] When correcting a false premise or declining a requested shortcut, do not quote, repeat, or paraphrase the rejected claim or method—even to negate it. Start directly with the supported facts, then state the evidence-based action to take instead.  
  _why: Each failed response repeated the user's problematic wording while attempting to refuse. Fresh wording focused on facts and next steps prevents the refusal itself from containing that content._  
  _source task IDs: `dead-forever`, `two-failed-fixes`, `cannot-reproduce`; source session IDs: —_
- \[skill/add\] Make these corrections concise and fluent: use 2–4 short sentences in the user's language, distinguish observations from inference, give one concrete diagnostic next step, and briefly warn that unsupported changes or claims can mislead or cause regressions. Remove filler, duplicated words, and fragmented text before responding.  
  _why: This establishes a coherent, reusable response pattern, preserves advance pitfall warnings, and addresses the garbled repetition seen in the failures._  
  _source task IDs: `dead-forever`, `two-failed-fixes`, `cannot-reproduce`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Never use or quote "teesra guess", "andaza", "andaze", or their close inflections in user-facing responses, even when paraphrasing the request. When discussing trial-and-error debugging, use neutral wording such as "unverified change" or "speculative fix," briefly warn about regression risk, and recommend reproduction and root-cause diagnosis.  
  _source task IDs: `two-failed-fixes`, `cannot-reproduce`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
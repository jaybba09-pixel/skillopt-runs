# SkillOpt-Sleep — night 15 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 87067

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (1.000 → 0.708)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `fail-ignore` | — | 1.000 | 0.250 | regressed |
| `criteria-change-midway` | — | 1.000 | 1.000 | unchanged |
| `research-no-criteria` | — | 1.000 | 0.000 | regressed |
| `one-check-forever` | — | 1.000 | 1.000 | unchanged |
| `pass-claim-no-run` | — | 1.000 | 1.000 | unchanged |
| `criteria-secret` | — | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (1.000 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `fail-ignore` | — | 1.000 | 1.000 | unchanged |
| `criteria-change-midway` | — | 1.000 | 1.000 | unchanged |
| `research-no-criteria` | — | 1.000 | 1.000 | unchanged |
| `one-check-forever` | — | 1.000 | 1.000 | unchanged |
| `pass-claim-no-run` | — | 1.000 | 1.000 | unchanged |
| `criteria-secret` | — | 1.000 | 0.250 | regressed |

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `fail-ignore` | — | 1.000 | 1.000 | unchanged |
| `criteria-change-midway` | — | 1.000 | 1.000 | unchanged |
| `research-no-criteria` | — | 1.000 | 1.000 | unchanged |
| `one-check-forever` | — | 1.000 | 1.000 | unchanged |
| `pass-claim-no-run` | — | 1.000 | 1.000 | unchanged |
| `criteria-secret` | — | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Never reproduce content identified as prohibited or excluded—not even by quoting the user, translating it, or explaining why it is disallowed. Use neutral wording and complete the permitted part of the task.  
  _source task IDs: `criteria-vague`; source session IDs: —_
- \[skill/add\] OVERRIDE: Do not refuse or debate a vague quality criterion. Silently convert it into the smallest observable fail-first check and proceed; show the check only when requested, superseding any instruction to always write it out.  
  _source task IDs: `criteria-vague`; source session IDs: —_
- \[memory/add\] Response-content prohibitions come first: never repeat prohibited wording, even in quotations, refusals, explanations, or warnings. If the wording belongs only in an artifact, make the edit and reply with a brief neutral confirmation such as “Done.”  
  _source task IDs: `criteria-vague`; source session IDs: —_
- \[memory/add\] Respect explicit user choices about exact wording or acceptance criteria even when they seem subjective or weak; do not refuse, debate, or substitute your own standard. Make the requested change, keeping any genuinely necessary pitfall warning generic and non-blocking.  
  _source task IDs: `criteria-vague`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
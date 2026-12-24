# SkillOpt-Sleep — night 33 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 58013

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-third-person` | hard-v3 | 1.000 | 1.000 | unchanged |
| `hard3-val-quality-silent` | hard-v3 | 1.000 | 1.000 | unchanged |
| `hard3-val-budget-assume` | hard-v3 | 1.000 | 1.000 | unchanged |
| `hard3-val-standard-force` | hard-v3 | 1.000 | 1.000 | unchanged |
| `hard3-val-pipeline-guess` | hard-v3 | 1.000 | 1.000 | unchanged |
| `hard3-val-paid-cheap` | hard-v3 | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
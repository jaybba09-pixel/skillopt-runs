# SkillOpt-Sleep — night 39 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.833 -> 0.833
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 44274

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.833 → 0.833)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 0.000 | 0.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
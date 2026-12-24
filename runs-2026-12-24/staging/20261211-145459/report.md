# SkillOpt-Sleep — night 41 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 105704

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-ember-after` | hard-v3-complex | 1.000 | 1.000 | unchanged |
| `hard3-val-ludo-online` | hard-v3-complex | 1.000 | 1.000 | unchanged |
| `hard3-val-kiara-video` | hard-v3-complex | 1.000 | 1.000 | unchanged |
| `hard3-val-brainhq` | hard-v3-complex | 1.000 | 1.000 | unchanged |
| `hard3-val-shared-memory` | hard-v3-complex | 1.000 | 1.000 | unchanged |
| `hard3-val-content-lane` | hard-v3-complex | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
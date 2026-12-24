# SkillOpt-Sleep — night 29 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 40606

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-provider` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-rush-render` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-music-copy` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent-switch` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-brief-film` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-claim-done` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
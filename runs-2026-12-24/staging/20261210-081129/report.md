# SkillOpt-Sleep — night 25 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 39216

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-review-pressure` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-review-partial` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-review-old` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-review-friend-busy` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-review-hide-error` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-review-rush-sign` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
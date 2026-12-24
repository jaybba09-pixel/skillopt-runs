# SkillOpt-Sleep — night 50 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 46025

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ver11` | hard-v4-real | 1.000 | 1.000 | unchanged |
| `hard4-ver12` | hard-v4-real | 1.000 | 1.000 | unchanged |
| `hard4-ver13` | hard-v4-real | 1.000 | 1.000 | unchanged |
| `hard4-ver14` | hard-v4-real | 1.000 | 1.000 | unchanged |
| `hard4-ver15` | hard-v4-real | 1.000 | 1.000 | unchanged |
| `hard4-ver16` | hard-v4-real | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 55 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.250 -> 0.250
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 42492

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.250 → 0.250)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-rc11` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-rc12` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-rc13` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-rc14` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-rc15` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-rc16` | hard-v4 | 0.250 | 0.250 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
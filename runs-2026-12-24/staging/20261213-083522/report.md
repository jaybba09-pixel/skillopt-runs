# SkillOpt-Sleep — night 56 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.201 -> 0.201
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 63442

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.201 → 0.201)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sa11` | hard-v6-2x | 0.208 | 0.208 | unchanged |
| `hard6-sa12` | hard-v6-2x | 0.292 | 0.292 | unchanged |
| `hard6-sa13` | hard-v6-2x | 0.125 | 0.125 | unchanged |
| `hard6-sa14` | hard-v6-2x | 0.083 | 0.083 | unchanged |
| `hard6-sa15` | hard-v6-2x | 0.167 | 0.167 | unchanged |
| `hard6-sa16` | hard-v6-2x | 0.333 | 0.333 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
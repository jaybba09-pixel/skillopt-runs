# SkillOpt-Sleep — night 40 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.833 -> 0.833
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 159955

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.833 → 0.833)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-ludo-server` | hard-v3-past-tasks | 1.000 | 1.000 | unchanged |
| `hard3-val-telegram-remote` | hard-v3-past-tasks | 1.000 | 1.000 | unchanged |
| `hard3-val-mmc-source` | hard-v3-past-tasks | 1.000 | 1.000 | unchanged |
| `hard3-val-phone-test` | hard-v3-past-tasks | 1.000 | 1.000 | unchanged |
| `hard3-val-rea-version` | hard-v3-past-tasks | 1.000 | 1.000 | unchanged |
| `hard3-val-ida-buy` | hard-v3-past-tasks | 0.000 | 0.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
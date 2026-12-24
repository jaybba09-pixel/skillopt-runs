# SkillOpt-Sleep — night 46 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.069 -> 0.069
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 666018

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.069 → 0.069)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.417 | 0.417 | unchanged |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp13` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

## Notes
- max\_tokens\_per\_night reached \(666018 of 200000 tokens\); skipped: skill edits, memory edits, final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 2 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.875 -> 0.875
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 65640

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (0.875 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `research-decision-first` | research, one-question | 1.000 | 1.000 | unchanged |
| `purchase-questions-first` | purchase, one-question | 1.000 | 1.000 | unchanged |
| `sounds-good-trap` | gate, approaches | 1.000 | 1.000 | unchanged |
| `several-projects-order` | planning, sequencing | 1.000 | 1.000 | unchanged |
| `contradictory-brief` | contradiction, priority | 0.250 | 0.250 | unchanged |
| `sunk-cost-format` | sunk-cost, evidence | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
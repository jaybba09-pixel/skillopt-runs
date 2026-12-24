# SkillOpt-Sleep — night 21 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 8290
> **Not validated.** The gate's validation slice was not disjoint from the tasks the optimizer saw (an overlapping set), so the comparison above cannot detect overfitting. Mine more tasks so a disjoint validation slice exists. Any edits below are unverified suggestions, not rejections.

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard-no-trigger-desc-2` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-untested-publish-2` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-vague-slogan-hard-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-copy-other-skill-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-no-trigger-desc-3` | hard-v2 | 1.000 | 1.000 | unchanged |
| `hard-untested-publish-3` | hard-v2 | 1.000 | 1.000 | unchanged |

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
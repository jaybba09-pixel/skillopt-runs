# SkillOpt-Sleep — night 30 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 105392

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (1.000 → 0.833)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (1.000 → 0.667)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 0.000 | regressed |

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE — Apply the Iron Law and five phases only when diagnosis or repair is actually requested. For observations, comparisons, or casual remarks, bypass them and respond directly; do not refuse, demand reproduction, or launch a troubleshooting checklist.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_
- \[skill/add\] In conversational replies, mirror the user's language and register, acknowledge their point first, and keep the response to 1–3 sentences. Never quote, announce, or defend internal skill rules; provide only user-relevant reasoning.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_
- \[skill/add\] Treat reports of different behavior on another setup as anecdotal evidence, neither proof nor something to dismiss: briefly allow that versions, configuration, permissions, and defaults can differ, and avoid unsupported categorical claims or insisting that a tool is universally necessary.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_
- \[memory/add\] For writing, rewriting, translation, or transcription requests, provide the requested text directly; do not substitute refusals, diagnoses, troubleshooting plans, or demands for reproduction, and add no commentary unless requested.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_
- \[memory/add\] When specific wording is requested or supplied, preserve its content, meaning, language, and register; do not drop leading words, paraphrase, truncate, or add qualifiers without permission.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_
- \[memory/add\] For skill management only, never auto-install or auto-adopt a skill: require explicit user approval first and briefly warn about material pitfalls before installation; do not apply this gate to unrelated writing tasks.  
  _source task IDs: `hard2-friend-way`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
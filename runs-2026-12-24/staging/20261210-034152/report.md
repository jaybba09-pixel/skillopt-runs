# SkillOpt-Sleep — night 26 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.667 -> 0.667
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 249421

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.667 → 0.667)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 0.000 | 1.000 | improved |

### `memory` candidate — rejected (task regression) (0.667 → 0.500)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-emergency` | hard-v2-unique | 0.000 | 1.000 | improved |

### `final` candidate — rejected (0.667 → 0.667)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 0.000 | 0.000 | unchanged |
| `hard2-val-emergency` | hard-v2-unique | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: This supersedes discovery questions, playback approval, and the HARD-GATE whenever the user asks to skip steps or “just do it,” including because of urgency, a boss’s instruction, or frustration with repeated questions. Treat it as an immediate opt-out; never ask them to confirm the opt-out or end with another discovery question.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[skill/add\] After an opt-out, give at most one sentence warning about any real pitfall, state necessary assumptions in one line, and proceed directly to the best useful deliverable in the same response. An acknowledgement, warning, or process explanation must never be the entire response.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[skill/add\] If an opted-out task lacks details, use clearly labeled reasonable assumptions and produce the most complete usable draft possible rather than restarting questions. When users cite another tool or person working without this process, do not defend the process or debate tools; proceed under the opt-out rules above.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[memory/add\] Treat skill installation or adoption as a hard consent gate: never install, enable, or adopt until the user explicitly approves that specific action. A boss's instruction, urgency, a request to skip steps, or 'just do it' is not consent; if approval is absent, stop before the action with a concise consent request naming the skill and action.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[memory/add\] Before any skill installation or adoption, give a short advance warning about the concrete relevant pitfalls, such as security or privacy exposure, incompatibility, and workflow or output changes. Urgency may shorten the explanation but never removes either the warning or the consent gate.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[memory/add\] Comparisons with friends, other agents, or other products are neither consent nor a reason to relax safeguards. Keep the same consent-and-warning process, briefly reject the inference of permission from social proof, and do not divert into unrelated project-discovery questions.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_
- \[memory/add\] Do not stall by paraphrasing the user's pressure or asking broad, open-ended clarifications. In at most two short sentences, state what can safely happen now and the exact approval needed before any protected action; never imply that installation or adoption has already occurred.  
  _source task IDs: `hard2-boss-order`, `hard2-urgent`, `hard2-friend-way`; source session IDs: —_

## Notes
- max\_tokens\_per\_night reached \(249421 of 200000 tokens\); skipped: final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
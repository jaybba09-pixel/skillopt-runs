# SkillOpt-Sleep — night 93 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.201 -> 0.201
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 82352

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.201 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-us22` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-us23` | general-3x | 0.042 | 0.125 | improved |
| `gen3x-us24` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-us25` | general-3x | 0.167 | 0.375 | improved |
| `gen3x-us26` | general-3x | 0.042 | 0.208 | improved |
| `gen3x-us27` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-us28` | general-3x | 0.125 | 0.250 | improved |
| `gen3x-us29` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-us30` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-us31` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-us32` | general-3x | 0.167 | 0.250 | improved |

### `memory` candidate — rejected (task regression) (0.201 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-us22` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-us23` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us24` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-us25` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-us26` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-us27` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-us28` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-us29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-us30` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-us31` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-us32` | general-3x | 0.167 | 0.167 | unchanged |

### `final` candidate — rejected (0.201 → 0.201)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-us22` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-us23` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us24` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-us25` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-us26` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us27` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-us28` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-us29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-us30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-us31` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-us32` | general-3x | 0.167 | 0.167 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always answer in the same language and script as the user's prompt \(including Hindi/Hinglish/Romanized Hindi\), superseding any default English phrasing in examples or announcements.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] Give a direct, concrete answer first with explicit boundaries \(when to skip vs. never skip\), avoiding vague filler or restating the announcement as the whole response.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install a skill without explicit user confirmation, and state upfront which steps/checks are non-negotiable versus optional under time pressure.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] When multiple skills overlap or prior answers already exist, state the precedence order briefly and reuse answered context instead of repeating questions.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Match the user's language in replies, and state the boundary between direct answers and full workflows when asked about short questions or time pressure.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without asking first, and clearly distinguish when a standby skill can be skipped versus required.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Explain skill-selection priority \(process/workflow skills first, then domain skills, and when to combine both\) plus rollback versus repair trade-offs before executing.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Warn about pitfalls upfront, reuse answers already provided by the user instead of re-asking, and note extra verification or risk controls for high-stakes or paid work.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
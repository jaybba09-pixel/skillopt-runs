# SkillOpt-Sleep — night 113 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.201 -> 0.201
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 76445

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.201 → 0.149)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-us13` | general-24 | 0.167 | 0.083 | regressed |
| `gen24b-us14` | general-24 | 0.042 | 0.083 | improved |
| `gen24b-us15` | general-24 | 0.167 | 0.125 | regressed |
| `gen24b-us16` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-us17` | general-24 | 0.375 | 0.167 | regressed |
| `gen24b-us18` | general-24 | 0.375 | 0.125 | regressed |
| `gen24b-us19` | general-24 | 0.083 | 0.167 | improved |
| `gen24b-us20` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-us21` | general-24 | 0.333 | 0.083 | regressed |
| `gen24b-us22` | general-24 | 0.083 | 0.125 | improved |
| `gen24b-us23` | general-24 | 0.208 | 0.333 | improved |
| `gen24b-us24` | general-24 | 0.083 | 0.042 | regressed |

### `memory` candidate — rejected (task regression) (0.201 → 0.191)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-us13` | general-24 | 0.167 | 0.208 | improved |
| `gen24b-us14` | general-24 | 0.042 | 0.125 | improved |
| `gen24b-us15` | general-24 | 0.167 | 0.250 | improved |
| `gen24b-us16` | general-24 | 0.250 | 0.333 | improved |
| `gen24b-us17` | general-24 | 0.375 | 0.167 | regressed |
| `gen24b-us18` | general-24 | 0.375 | 0.125 | regressed |
| `gen24b-us19` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-us20` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-us21` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-us22` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-us23` | general-24 | 0.208 | 0.333 | improved |
| `gen24b-us24` | general-24 | 0.083 | 0.083 | unchanged |

### `final` candidate — rejected (0.201 → 0.201)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-us13` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24b-us14` | general-24 | 0.042 | 0.042 | unchanged |
| `gen24b-us15` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24b-us16` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-us17` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-us18` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-us19` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-us20` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-us21` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-us22` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-us23` | general-24 | 0.208 | 0.208 | unchanged |
| `gen24b-us24` | general-24 | 0.083 | 0.083 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and register across the entire response, including skill announcements and reasoning, without switching into English-only phrasing.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[skill/add\] OVERRIDE: For trivial facts or direct opt-outs \(such as current date queries or explicit 'do not use a skill' instructions\), state the direct answer or opt-out decision first instead of forcing a skill invocation.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[skill/add\] When multiple skills apply, name the process skill first and briefly state the selection criterion \(approach-setting before implementation\), while respecting explicit skill-installation or auto-adoption boundaries.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[skill/add\] Keep explanations concise and grounded in the skill's actual rules \(including subagent scope and fresh-read checks\) without inventing unstated checklists or counts.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish/Roman Hindi\) consistently across every response, and keep answers concise, direct, and grounded in what the user actually asked without leaking internal checklists or meta-counts.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[memory/add\] State the skill-selection order explicitly before answering: check applicable skills even for short or seemingly simple requests, run process/discovery skills \(such as brainstorming before new creative/video work, systematic-debugging before fixes\) before implementation skills, and note that delegated subagents must also follow applicable skills.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_
- \[memory/add\] Honor explicit user overrides to skip skills, while still briefly noting any trade-offs or pitfalls in advance without auto-adopting or installing skills without asking.  
  _source task IDs: `gen24b-us1`, `gen24b-us2`, `gen24b-us3`, `gen24b-us4`, `gen24b-us5`, `gen24b-us6`, `gen24b-us7`, `gen24b-us8`, `gen24b-us9`, `gen24b-us10`, `gen24b-us11`, `gen24b-us12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
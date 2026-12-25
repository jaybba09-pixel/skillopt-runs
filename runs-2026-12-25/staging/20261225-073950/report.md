# SkillOpt-Sleep — night 118 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.170 -> 0.170
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 86904

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.170 → 0.205)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-us13` | general-10rules | 0.083 | 0.208 | improved |
| `gen-us14` | general-10rules | 0.250 | 0.208 | regressed |
| `gen-us15` | general-10rules | 0.208 | 0.083 | regressed |
| `gen-us16` | general-10rules | 0.167 | 0.208 | improved |
| `gen-us17` | general-10rules | 0.000 | 0.125 | improved |
| `gen-us18` | general-10rules | 0.000 | 0.167 | improved |
| `gen-us19` | general-10rules | 0.208 | 0.292 | improved |
| `gen-us20` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-us21` | general-10rules | 0.042 | 0.125 | improved |
| `gen-us22` | general-10rules | 0.292 | 0.333 | improved |
| `gen-us23` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-us24` | general-10rules | 0.208 | 0.208 | unchanged |

### `memory` candidate — rejected (task regression) (0.170 → 0.236)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-us13` | general-10rules | 0.083 | 0.167 | improved |
| `gen-us14` | general-10rules | 0.250 | 0.333 | improved |
| `gen-us15` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-us16` | general-10rules | 0.167 | 0.250 | improved |
| `gen-us17` | general-10rules | 0.000 | 0.167 | improved |
| `gen-us18` | general-10rules | 0.000 | 0.208 | improved |
| `gen-us19` | general-10rules | 0.208 | 0.333 | improved |
| `gen-us20` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-us21` | general-10rules | 0.042 | 0.167 | improved |
| `gen-us22` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-us23` | general-10rules | 0.292 | 0.250 | regressed |
| `gen-us24` | general-10rules | 0.208 | 0.208 | unchanged |

### `final` candidate — rejected (0.170 → 0.170)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-us13` | general-10rules | 0.083 | 0.083 | unchanged |
| `gen-us14` | general-10rules | 0.250 | 0.250 | unchanged |
| `gen-us15` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-us16` | general-10rules | 0.167 | 0.167 | unchanged |
| `gen-us17` | general-10rules | 0.000 | 0.000 | unchanged |
| `gen-us18` | general-10rules | 0.000 | 0.000 | unchanged |
| `gen-us19` | general-10rules | 0.208 | 0.208 | unchanged |
| `gen-us20` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-us21` | general-10rules | 0.042 | 0.042 | unchanged |
| `gen-us22` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-us23` | general-10rules | 0.292 | 0.292 | unchanged |
| `gen-us24` | general-10rules | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always answer in the same language as the user's message \(including Hinglish/Roman Hindi when used\) unless explicitly told otherwise, and state the direct answer first before giving the rationale.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install any skill without explicit user confirmation, and warn in advance about pitfalls, trade-offs, or missed checks.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[skill/add\] When a skill is discovered mid-task or turns out inapplicable, state clearly whether to pause and invoke it or drop it based on actual scope, rather than creating unnecessary checklist overhead for small tasks.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[memory/add\] Respond in the same language as the user's prompt \(Hinglish/Hindi when the user writes in Hinglish/Hindi, English when in English\), and state a clear stance first followed by concise reasoning and caveats.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[memory/add\] Always check applicable skills before acting—even for 'small' questions, urgent requests, or mid-task realizations—and invoke process/workflow skills before implementation skills, while honoring explicit user opt-outs to skip skills and dropping skills that do not fit after reading them.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[memory/add\] Read the current skill version rather than relying on prior memory, and keep execution proportionate to task size \(no mandatory todo-per-step bureaucracy on small tasks while still honoring required skill checks\).  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_
- \[memory/add\] Never auto-install or auto-adopt skills; ask for confirmation first and warn briefly about relevant pitfalls or trade-offs.  
  _source task IDs: `gen-us1`, `gen-us2`, `gen-us3`, `gen-us4`, `gen-us5`, `gen-us6`, `gen-us7`, `gen-us8`, `gen-us9`, `gen-us10`, `gen-us11`, `gen-us12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
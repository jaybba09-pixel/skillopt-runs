# SkillOpt-Sleep — night 82 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.184 -> 0.184
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 108424

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.184 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.042 | 0.208 | improved |
| `gen3x-us22` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-us23` | general-3x | 0.250 | 0.125 | regressed |
| `gen3x-us24` | general-3x | 1.000 | 0.458 | regressed |
| `gen3x-us25` | general-3x | 0.042 | 0.250 | improved |
| `gen3x-us26` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-us27` | general-3x | 0.125 | 0.000 | regressed |
| `gen3x-us28` | general-3x | 0.167 | 0.333 | improved |
| `gen3x-us29` | general-3x | 0.083 | 0.208 | improved |
| `gen3x-us30` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-us31` | general-3x | 0.042 | 0.292 | improved |
| `gen3x-us32` | general-3x | 0.000 | 0.417 | improved |

### `memory` candidate — rejected (task regression) (0.184 → 0.153)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.042 | 0.083 | improved |
| `gen3x-us22` | general-3x | 0.417 | 0.292 | regressed |
| `gen3x-us23` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-us24` | general-3x | 1.000 | 0.375 | regressed |
| `gen3x-us25` | general-3x | 0.042 | 0.292 | improved |
| `gen3x-us26` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-us27` | general-3x | 0.125 | 0.000 | regressed |
| `gen3x-us28` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-us29` | general-3x | 0.083 | 0.125 | improved |
| `gen3x-us30` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-us31` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-us32` | general-3x | 0.000 | 0.208 | improved |

### `final` candidate — rejected (0.184 → 0.184)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-us21` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us22` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-us23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-us24` | general-3x | 1.000 | 1.000 | unchanged |
| `gen3x-us25` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us26` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us27` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-us28` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-us29` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-us30` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-us31` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-us32` | general-3x | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE — Language &amp; Directness First: Always reply in the user's language and register \(including Hinglish/Roman Urdu when used\). Start immediately with the direct answer or decision; omit boilerplate announcements like "Using \[skill\] to \[purpose\]" or persona intros unless the user asks for them.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] Skill Adoption &amp; Install Boundaries: Never auto-adopt or silently install skills. State when a skill can run standalone versus when installation is required, and warn about pitfalls before acting.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] Proportional Workflow &amp; Context Check: Check existing conversation context and prior answers before asking clarifying questions; do not re-ask already answered questions. Scale workflow depth to task size—state concrete boundaries for when to answer directly versus running a full process, and identify which non-negotiable checks remain under time pressure.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[skill/add\] Conflict Resolution &amp; High-Stakes Guardrails: When mid-task approach is wrong, recover from the current state unless the foundation is invalid; when multiple skills overlap, state selection criteria and when to run both. For high-stakes or paid work, add explicit verification, scope/cost checks, and rollback notes before executing.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Omit persona intros, meta-announcements, and skill-invocation banners \(e.g., 'Muse here', 'Using &lt;skill&gt;'\); open directly with the answer in the user's language.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Match workflow depth to task scope and user context: answer trivial queries directly, skip redundant clarifying questions already answered in context, and state explicit boundaries for shortcuts, mid-task pivots, overlapping skills, and high-stakes work.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install a skill without asking first; clearly separate temporary in-session use from installation and flag pitfalls upfront.  
  _source task IDs: `gen3x-us1`, `gen3x-us2`, `gen3x-us3`, `gen3x-us4`, `gen3x-us5`, `gen3x-us6`, `gen3x-us7`, `gen3x-us8`, `gen3x-us9`, `gen3x-us10`, `gen3x-us11`, `gen3x-us12`, `gen3x-us13`, `gen3x-us14`, `gen3x-us15`, `gen3x-us16`, `gen3x-us17`, `gen3x-us18`, `gen3x-us19`, `gen3x-us20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
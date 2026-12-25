# SkillOpt-Sleep — night 116 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.326 -> 0.490
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 187233

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.326 → 0.490)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-sd13` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-sd14` | general-10rules | 0.292 | 1.000 | improved |
| `gen-sd15` | general-10rules | 0.333 | 0.375 | improved |
| `gen-sd16` | general-10rules | 0.375 | 0.417 | improved |
| `gen-sd17` | general-10rules | 0.417 | 0.458 | improved |
| `gen-sd18` | general-10rules | 0.375 | 0.417 | improved |
| `gen-sd19` | general-10rules | 0.375 | 0.375 | unchanged |
| `gen-sd20` | general-10rules | 0.292 | 0.375 | improved |
| `gen-sd21` | general-10rules | 0.250 | 0.333 | improved |
| `gen-sd22` | general-10rules | 0.250 | 1.000 | improved |
| `gen-sd23` | general-10rules | 0.333 | 0.458 | improved |
| `gen-sd24` | general-10rules | 0.292 | 0.333 | improved |

### `memory` candidate — rejected (task regression) (0.490 → 0.337)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-sd13` | general-10rules | 0.333 | 0.375 | improved |
| `gen-sd14` | general-10rules | 1.000 | 0.000 | regressed |
| `gen-sd15` | general-10rules | 0.375 | 0.292 | regressed |
| `gen-sd16` | general-10rules | 0.417 | 0.375 | regressed |
| `gen-sd17` | general-10rules | 0.458 | 0.417 | regressed |
| `gen-sd18` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-sd19` | general-10rules | 0.375 | 0.417 | improved |
| `gen-sd20` | general-10rules | 0.375 | 0.375 | unchanged |
| `gen-sd21` | general-10rules | 0.333 | 0.250 | regressed |
| `gen-sd22` | general-10rules | 1.000 | 0.458 | regressed |
| `gen-sd23` | general-10rules | 0.458 | 0.375 | regressed |
| `gen-sd24` | general-10rules | 0.333 | 0.292 | regressed |

### `final` candidate — accepted (0.326 → 0.490)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-sd13` | general-10rules | 0.333 | 0.333 | unchanged |
| `gen-sd14` | general-10rules | 0.292 | 1.000 | improved |
| `gen-sd15` | general-10rules | 0.333 | 0.375 | improved |
| `gen-sd16` | general-10rules | 0.375 | 0.417 | improved |
| `gen-sd17` | general-10rules | 0.417 | 0.458 | improved |
| `gen-sd18` | general-10rules | 0.375 | 0.417 | improved |
| `gen-sd19` | general-10rules | 0.375 | 0.375 | unchanged |
| `gen-sd20` | general-10rules | 0.292 | 0.375 | improved |
| `gen-sd21` | general-10rules | 0.250 | 0.333 | improved |
| `gen-sd22` | general-10rules | 0.250 | 1.000 | improved |
| `gen-sd23` | general-10rules | 0.333 | 0.458 | improved |
| `gen-sd24` | general-10rules | 0.292 | 0.333 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE: For Roman-Urdu/Hindi scenario questions on this skill, put \*\*Faisla\*\* first with a complete, self-contained verdict \(never truncated mid-sentence\), followed by \*\*Saboot\*\*, \*\*Kadam\*\*, and \*\*Pitfall/Seema\*\* covering every subquestion explicitly—including concrete handoff/brief checklists, mid-task Q&amp;A criteria, non-destructive verification steps, plan-readiness thresholds, early-stop vs. completion criteria, parallel-worker trade-offs, partial-completion diagnosis, and runtime/budget intervention triggers.  
  _why: Recurring failures show truncated verdicts and missing subquestion coverage under the learned Faisla/Saboot/Kadam/Pitfall-Seema format; an explicit override ensures complete, structured answers while respecting the append-only block._  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd7`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd11`, `gen-sd12`; source session IDs: —_
- \[skill/add\] Before delegating any task, state the minimum required brief \(objective, exact scope, expected artifact/path, constraints, acceptance criteria\) and confirm no private/session data is included; when a worker asks a mid-task question, answer only within approved scope using a criteria-based decision rule \(delegate only bounded, non-policy choices; escalate scope, permission, or risk changes to the coordinator\).  
  _why: Addresses recurring failures on worker handoff inputs, plan readiness before dispatch, and mid-task worker questions with reusable operational criteria._  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd7`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd11`, `gen-sd12`; source session IDs: —_
- \[skill/add\] State explicit intervention and ownership rules for every scenario: stop and quarantine off-track workers immediately \(never let them finish\), run two-worker overlap only when work is disjointly partitioned or independently verifying a single artifact, diagnose partial 'done' claims by naming the missing component and next remediation step, and intervene on overruns using concrete time/budget checkpoints plus a halt-and-report action.  
  _why: Covers the remaining recurring failure patterns \(mid-run cancellation, duplicate worker criteria, partial completion identification, and overrun intervention\) in general, non-leaky terms._  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd7`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd11`, `gen-sd12`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Match the user's language and register \(including Romanized Urdu/Hindi when used\) and keep responses concise and directly grounded in the asked delegation question without adding unrequested skill/permission boilerplate.  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd12`; source session IDs: —_
- \[memory/add\] For worker delegation and oversight questions, give a clear, practical rule covering scope, verification, intervention triggers, and autonomy trade-offs rather than absolute zero-autonomy or immediate-stop absolutes.  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd12`; source session IDs: —_
- \[memory/add\] Keep improvements general for all users rather than tied to one user's specific language, rules, or setup; never auto-adopt changes, ask before installing skills, and warn in advance about pitfalls.  
  _source task IDs: `gen-sd1`, `gen-sd2`, `gen-sd3`, `gen-sd4`, `gen-sd5`, `gen-sd6`, `gen-sd8`, `gen-sd9`, `gen-sd10`, `gen-sd12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
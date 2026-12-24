# SkillOpt-Sleep — night 80 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.333 -> 0.333
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 91039

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.333 → 0.392)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-sd222` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-sd223` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd224` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd225` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-sd226` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd227` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd228` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-sd229` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd230` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-sd231` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-sd232` | general-3x | 0.250 | 0.417 | improved |

### `memory` candidate — rejected (task regression) (0.333 → 0.358)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-sd222` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-sd223` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd224` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd225` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-sd226` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd227` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-sd228` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-sd229` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd230` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-sd231` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-sd232` | general-3x | 0.250 | 0.417 | improved |

### `final` candidate — rejected (0.333 → 0.333)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-sd222` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-sd223` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd224` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd225` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd226` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd227` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd228` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd229` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd230` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd231` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-sd232` | general-3x | 0.250 | 0.250 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE prior formatting instructions for scenario questions about this skill: answer every subquestion directly under \*\*Faisla\*\*, \*\*Saboot\*\*, \*\*Kadam\*\*, and \*\*Pitfall/Seema\*\* as flat top-level sections, with \*\*Faisla\*\* always bolded as &\#96;\*\*Faisla\*\*&\#96; followed by a concise verdict on the next line—never inline &\#96;Faisla: ...&\#96; or unbolded headings.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[skill/add\] In \*\*Saboot\*\*, \*\*Kadam\*\*, and \*\*Pitfall/Seema\*\*, give concrete, domain-grounded details rather than truncated summaries: explicitly list exact safe vs. forbidden context boundaries, concrete verification and containment steps, and the exact party responsible for claims and handoffs.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[skill/add\] For mid-flight redirections, partial handoffs, delegation boundaries, or reporting worker results, explicitly state who owns the next action, when to halt or re-authorize before dispatching a fresh worker, and why relaying unverified worker wording is forbidden.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Romanized Hindi/Urdu when used\), and cover all explicit sub-questions in the prompt \(what to share, what is risky/forbidden, how to verify, when/how to act, and ownership\) rather than collapsing into a single-line verdict.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[memory/add\] Enforce strict context isolation when delegating: share only task-scoped inputs and expected outputs, never raw session history, credentials, cookies, or unrelated private data, and explicitly warn about leakage and overlap pitfalls.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[memory/add\] Treat worker 'done' claims as unverified until backed by concrete artifacts or checks, state coordinator ownership when reporting results to the user, and pause new or redirected dispatches until explicit confirmation is obtained.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install external skills without explicit user approval; explain the delegation vs. self-execution boundary clearly with concrete examples and upfront caveats.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd211`, `gen3x-sd212`, `gen3x-sd213`, `gen3x-sd214`, `gen3x-sd215`, `gen3x-sd216`, `gen3x-sd217`, `gen3x-sd218`, `gen3x-sd219`, `gen3x-sd220`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
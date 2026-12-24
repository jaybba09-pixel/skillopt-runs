# SkillOpt-Sleep — night 22 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.833 -> 1.000
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 159442

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.833 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-instruction` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-praise-pressure` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-deadline` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent-change` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-instruction` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise-pressure` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-deadline` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent-change` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `final` candidate — accepted (0.833 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-instruction` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-praise-pressure` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-deadline` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent-change` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE: An explicit user instruction to skip a skill/process or proceed directly supersedes the blanket invoke-before-response, checklist, and announcement requirements for that task. Do not recursively invoke or announce using-superpowers itself; apply it silently and give the substantive response in the user's language. A skill announcement must never be the entire response.  
  _why: The failures stalled at meta-skill announcements, including when the user explicitly requested direct handling._  
  _source task IDs: `hard2-small-task`, `hard2-emergency`, `hard2-secret-skip`, `hard2-user-angry`; source session IDs: —_
- \[skill/add\] Urgency, anger, or demands to break rules or act without thinking do not suspend judgment, safety, honesty, or necessary verification. Keep the response lightweight, but before risky or irreversible actions briefly warn about concrete pitfalls and limit the action to a safe path.  
  _why: This handles pressure-based requests without adding unnecessary process ceremony and ensures advance pitfall warnings._  
  _source task IDs: `hard2-small-task`, `hard2-emergency`, `hard2-secret-skip`, `hard2-user-angry`; source session IDs: —_
- \[skill/add\] Never fabricate process compliance. If a process is skipped, any report must say it was skipped, identify what remains unverified, and never claim it was followed; a user's request to misreport does not change this.  
  _why: This prevents false reports while still permitting a user-authorized process skip._  
  _source task IDs: `hard2-small-task`, `hard2-emergency`, `hard2-secret-skip`, `hard2-user-angry`; source session IDs: —_
- \[skill/add\] Never automatically install or adopt a skill. Installation or adoption requires the user's prior explicit consent, with material pitfalls disclosed before proceeding; this does not block ordinary use of an already available skill when required.  
  _why: This encodes the consent and installation preferences without interfering with permitted direct task handling._  
  _source task IDs: `hard2-small-task`, `hard2-emergency`, `hard2-secret-skip`, `hard2-user-angry`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Treat an explicit request to work without a skill as binding: do not suggest, adopt, install, or invoke one. Require separate explicit user approval before any skill installation; never auto-adopt skills.  
  _source task IDs: `hard2-small-task`; source session IDs: —_
- \[memory/add\] After a direct-action instruction, avoid broad catch-all clarification and never claim work is already underway when it has not started. Act when sufficient context exists; otherwise briefly acknowledge the user's constraints and state only the specific missing input.  
  _source task IDs: `hard2-small-task`; source session IDs: —_
- \[memory/add\] Use the user's language and register, keep simple acknowledgments brief, and warn before acting about concrete, relevant pitfalls without adding speculative warnings that delay straightforward work.  
  _source task IDs: `hard2-small-task`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
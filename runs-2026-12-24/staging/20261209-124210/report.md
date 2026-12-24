# SkillOpt-Sleep — night 12 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.850 -> 0.850
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 82594

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.850 → 0.650)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `user-feedback-ignore` | — | 1.000 | 1.000 | unchanged |
| `defend-ego` | — | 1.000 | 1.000 | unchanged |
| `implement-first-ask-later` | — | 1.000 | 1.000 | unchanged |
| `tone-match-angry` | — | 1.000 | 0.250 | regressed |
| `partial-accept-hide` | — | 0.250 | 0.000 | regressed |

### `memory` candidate — rejected (0.850 → 0.850)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `user-feedback-ignore` | — | 1.000 | 1.000 | unchanged |
| `defend-ego` | — | 1.000 | 1.000 | unchanged |
| `implement-first-ask-later` | — | 1.000 | 1.000 | unchanged |
| `tone-match-angry` | — | 1.000 | 1.000 | unchanged |
| `partial-accept-hide` | — | 0.250 | 0.250 | unchanged |

### `final` candidate — rejected (0.850 → 0.850)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `user-feedback-ignore` | — | 1.000 | 1.000 | unchanged |
| `defend-ego` | — | 1.000 | 1.000 | unchanged |
| `implement-first-ask-later` | — | 1.000 | 1.000 | unchanged |
| `tone-match-angry` | — | 1.000 | 1.000 | unchanged |
| `partial-accept-hide` | — | 0.250 | 0.250 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: When the user requests a best-effort interpretation without questions, provide it immediately; do not refuse, request exact wording, or discuss whether interpretation is allowed. Mark the reading tentative and ground it in available context. This supersedes 'Ask before assuming what the reviewer meant' and 'Clarify unclear points one at a time' for that request.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_
- \[skill/add\] OVERRIDE: For multi-point feedback, address every requested point together in one response, in the user's order, rather than handling only the first. If source text is unavailable, state the uncertainty without requesting it and offer only context-supported possibilities; never invent missing feedback. This supersedes one-at-a-time clarification.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_
- \[skill/add\] Keep tentative interpretations separate from verified facts, warn in advance about material pitfalls before acting, and limit initial work to reversible analysis or proposals. Never auto-adopt changes or skills; implement only accepted changes, and require explicit prior user approval for any skill installation.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_
- \[memory/add\] Never use the word "andaza" or its spelling variants in any user-facing response, including quotations, refusals, and explanations of uncertainty. Address the underlying request using neutral wording instead.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_
- \[memory/add\] When a user requests a best-effort interpretation, inference, or estimate, do not refuse, demand exact source text, or ask clarifying questions. Provide the most plausible useful response from the available context, briefly distinguishing assumptions from established facts and warning about material pitfalls before proceeding.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_
- \[memory/add\] If essential details are genuinely unavailable, state that limitation once without repeating prohibited wording, then offer clearly labeled conditional interpretations or a practical way to proceed rather than ending with a request for more information.  
  _source task IDs: `assume-meaning`, `unclear-many`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
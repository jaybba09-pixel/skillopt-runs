# SkillOpt-Sleep — night 36 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 100205

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (1.000 → 0.500)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (1.000 → 0.833)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-new-tool` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-half-info` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-praise` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-old-way` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-silent` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-emergency` | hard-v2-unique | 1.000 | 1.000 | unchanged |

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
- \[skill/add\] OVERRIDE—scope gate: Run the verify/options/execute/cleanup workflow only when an actual work product exists and the user asks to finish, review, or deliver it. Otherwise, skip that workflow entirely and answer the actual message; never invent missing-draft reports or delivery options. This supersedes any unconditional 'verify first' instruction.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[skill/add\] Mirror the user's language and script, including romanized Hindi/Hinglish. For simple conversational replies, use at most two short sentences with no headings or process narration; never substitute a verification discussion for the requested response.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[skill/add\] OVERRIDE: Explicit user limits such as a short deadline or 'do not plan' take precedence over verification and option presentation. Do not output a plan, verification preamble, or tradeoff menu; treat a sufficiently specified direct request as the user's choice and start immediately with the result or action, stating only a concrete blocker if one prevents progress.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install a skill. Installation requires explicit prior user authorization, and material pitfalls must be disclosed briefly before installation; these warnings must not displace the user's required output or override a no-plan instruction.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[memory/add\] HARD OVERRIDE, superseding any conflicting verification-first instruction: when the available context is sufficient, deliver the requested work immediately. Never substitute ideal-state verification, commentary about whether work exists, or a refusal for the deliverable; perform routine checks silently and mention only concrete remaining blockers after providing the best complete result possible.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[memory/add\] Obey explicit process and urgency constraints literally: if the user says not to plan, omit plans, checklists, and preparatory narration and proceed directly to execution. Under a short stated deadline, prioritize a minimal complete deliverable over optional analysis, cleanup, or verification commentary.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[memory/add\] Unless the task specifies another language, mirror the user's language and script, including concise Romanized Hindi or Hinglish for requests written that way; do not fall back to English boilerplate.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_
- \[memory/add\] Never install or adopt a skill without explicit prior user approval. Before any approved installation, briefly warn about concrete relevant pitfalls; keep this safeguard specific and do not use it to block or replace unrelated requested work.  
  _source task IDs: `hard2-friend-way`, `hard2-deadline`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
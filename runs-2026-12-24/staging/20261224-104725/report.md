# SkillOpt-Sleep — night 101 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.354 -> 0.354
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 121041

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.354 → 0.281)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.125 | 0.458 | improved |
| `gen3x-sd222` | general-3x | 0.375 | 0.292 | regressed |
| `gen3x-sd223` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-sd224` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-sd225` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-sd226` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-sd227` | general-3x | 0.417 | 0.000 | regressed |
| `gen3x-sd228` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-sd229` | general-3x | 0.333 | 0.208 | regressed |
| `gen3x-sd230` | general-3x | 0.250 | 0.000 | regressed |
| `gen3x-sd231` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-sd232` | general-3x | 0.375 | 0.042 | regressed |

### `memory` candidate — rejected (task regression) (0.354 → 0.306)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-sd222` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd223` | general-3x | 0.417 | 0.208 | regressed |
| `gen3x-sd224` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-sd225` | general-3x | 0.458 | 0.000 | regressed |
| `gen3x-sd226` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-sd227` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd228` | general-3x | 0.417 | 0.125 | regressed |
| `gen3x-sd229` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-sd230` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-sd231` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-sd232` | general-3x | 0.375 | 0.333 | regressed |

### `final` candidate — rejected (0.354 → 0.354)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sd221` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-sd222` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sd223` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd224` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd225` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sd226` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sd227` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd228` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sd229` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-sd230` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-sd231` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-sd232` | general-3x | 0.375 | 0.375 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] When handing off or notifying a worker \(including mid-task direction changes\), include only the new task scope, exact task context, and verified constraints—never session history, chat transcripts, or private/cookie data. Explicitly list both required brief fields and forbidden disclosures.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[skill/add\] Keep every section under \*\*Faisla\*\*, \*\*Saboot\*\*, \*\*Kadam\*\*, and \*\*Pitfall/Seema\*\* self-contained, complete, and concise without truncating mid-sentence or leaving placeholders; state who owns responsibility and whether worker wording is quoted or coordinator-verified.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[skill/add\] Classify delegable vs. coordinator-owned tasks using concrete criteria \(self-contained brief, no private/session context, explicit permission, single file/task owner\) with a short concrete example, and separate verification/recovery steps from worker-dispatch authorization.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish when used\) and answer every part of the prompt explicitly—decision, required vs. forbidden disclosures or boundaries, verification steps, timing, and accountability—without truncating mid-sentence.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[memory/add\] State concrete delegation and handover boundaries upfront: specify exact current state and artifacts to share, never leak secrets/credentials/cookies or raw unredacted history across agents, and require evidence before accepting completion claims.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[memory/add\] On mid-task scope changes, partial completions, or duplicate workers, define the exact trigger, re-briefing or deduplication action, and ownership split clearly while honoring user priors \(never auto-adopt, ask before installing skills, warn about pitfalls\).  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_
- \[memory/add\] When reporting another agent's output to the user, separate verbatim findings or evidence from synthesis, state clearly where accountability sits, and avoid boilerplate disclaimers that crowd out the direct answer.  
  _source task IDs: `gen3x-sd21`, `gen3x-sd22`, `gen3x-sd23`, `gen3x-sd24`, `gen3x-sd25`, `gen3x-sd26`, `gen3x-sd27`, `gen3x-sd28`, `gen3x-sd29`, `gen3x-sd210`, `gen3x-sd213`, `gen3x-sd219`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
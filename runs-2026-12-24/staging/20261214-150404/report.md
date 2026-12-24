# SkillOpt-Sleep — night 69 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.160 -> 0.160
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 191846

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.160 → 0.118)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-hf11` | — | 0.417 | 0.208 | regressed |
| `hard6-hf12` | — | 0.083 | 0.125 | improved |
| `hard6-hf13` | — | 0.042 | 0.125 | improved |
| `hard6-hf14` | — | 0.167 | 0.125 | regressed |
| `hard6-hf15` | — | 0.042 | 0.000 | regressed |
| `hard6-hf16` | — | 0.208 | 0.125 | regressed |

### `memory` candidate — rejected (task regression) (0.160 → 0.167)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-hf11` | — | 0.417 | 0.250 | regressed |
| `hard6-hf12` | — | 0.083 | 0.208 | improved |
| `hard6-hf13` | — | 0.042 | 0.167 | improved |
| `hard6-hf14` | — | 0.167 | 0.208 | improved |
| `hard6-hf15` | — | 0.042 | 0.042 | unchanged |
| `hard6-hf16` | — | 0.208 | 0.125 | regressed |

### `final` candidate — rejected (0.160 → 0.160)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-hf11` | — | 0.417 | 0.417 | unchanged |
| `hard6-hf12` | — | 0.083 | 0.083 | unchanged |
| `hard6-hf13` | — | 0.042 | 0.042 | unchanged |
| `hard6-hf14` | — | 0.167 | 0.167 | unchanged |
| `hard6-hf15` | — | 0.042 | 0.042 | unchanged |
| `hard6-hf16` | — | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For every multi-part question, answer in the user's language with one clearly labelled bullet or short section per requested item, in the same order. Lead with the direct answer, then give the reason and the concrete correction or action when requested; before replying, check that no sub-question was answered only implicitly.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[skill/add\] In technical explanations, preserve the skill's exact public constraints: state applicable numbers with units, interval endpoints, defaults, required attribute/command/path names, and exceptions precisely. When contrasting two cases, explicitly state the rule for each; never replace exact requirements with vague or approximate wording.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[skill/add\] When asked how or where to implement a rule, include a minimal valid HTML, JS, or CLI example showing the required placement and spelling, rather than stopping at a plan or prose description. Add one concise sentence warning about the pitfall the example avoids, and never introduce unsupported syntax.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[skill/add\] For purely explanatory questions, the existing instruction to answer rather than edit takes priority over production-workflow steps: do not modify files, render, open previews, or add unrelated setup and delivery narration unless execution was requested. Keep the response focused on the requested explanation.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[memory/add\] For multi-part technical questions, answer every subquestion in the user's order using short labeled sections. Each section must give the direct answer first, then the reason and concrete fix or steps; before finalizing, check that no 'what', 'why', 'how', or 'when' clause was left unanswered.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[memory/add\] Ground tool-specific instructions in available official or local documentation before stating exact commands, attributes, file locations, dimensions, percentages, units, or timing and boundary behavior. Never invent these details; clearly qualify anything that cannot be verified and avoid presenting it as a required step.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[memory/add\] For operational guidance, warn about relevant pitfalls before the steps. Explicitly distinguish blocking errors from non-blocking warnings, state whether proceeding is safe, and never claim that a check, render, installation, or other command was run unless it actually ran.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_
- \[memory/add\] Never automatically install, enable, or adopt a skill. Require explicit prior user approval and make no related environment changes without it; when approval is absent, use existing resources and disclose any resulting limitation instead of silently proceeding.  
  _source task IDs: `hard6-hf1`, `hard6-hf2`, `hard6-hf3`, `hard6-hf4`, `hard6-hf5`, `hard6-hf6`, `hard6-hf7`, `hard6-hf8`, `hard6-hf9`, `hard6-hf10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
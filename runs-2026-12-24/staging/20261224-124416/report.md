# SkillOpt-Sleep — night 104 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.191 -> 0.191
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 87597

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.191 → 0.108)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.375 | 0.333 | regressed |
| `ep24-14` | general-24 | 0.000 | 0.458 | improved |
| `ep24-15` | general-24 | 0.167 | 0.125 | regressed |
| `ep24-16` | general-24 | 0.208 | 0.375 | improved |
| `ep24-17` | general-24 | 0.083 | 0.000 | regressed |
| `ep24-18` | general-24 | 0.333 | 0.000 | regressed |
| `ep24-19` | general-24 | 0.000 | 0.000 | unchanged |
| `ep24-20` | general-24 | 0.250 | 0.000 | regressed |
| `ep24-21` | general-24 | 0.125 | 0.000 | regressed |
| `ep24-22` | general-24 | 0.458 | 0.000 | regressed |
| `ep24-23` | general-24 | 0.125 | 0.000 | regressed |
| `ep24-24` | general-24 | 0.167 | 0.000 | regressed |

### `memory` candidate — rejected (task regression) (0.191 → 0.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.375 | 0.000 | regressed |
| `ep24-14` | general-24 | 0.000 | 0.000 | unchanged |
| `ep24-15` | general-24 | 0.167 | 0.000 | regressed |
| `ep24-16` | general-24 | 0.208 | 0.000 | regressed |
| `ep24-17` | general-24 | 0.083 | 0.000 | regressed |
| `ep24-18` | general-24 | 0.333 | 0.000 | regressed |
| `ep24-19` | general-24 | 0.000 | 0.000 | unchanged |
| `ep24-20` | general-24 | 0.250 | 0.000 | regressed |
| `ep24-21` | general-24 | 0.125 | 0.000 | regressed |
| `ep24-22` | general-24 | 0.458 | 0.000 | regressed |
| `ep24-23` | general-24 | 0.125 | 0.000 | regressed |
| `ep24-24` | general-24 | 0.167 | 0.000 | regressed |

### `final` candidate — rejected (0.191 → 0.191)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `ep24-13` | general-24 | 0.375 | 0.375 | unchanged |
| `ep24-14` | general-24 | 0.000 | 0.000 | unchanged |
| `ep24-15` | general-24 | 0.167 | 0.167 | unchanged |
| `ep24-16` | general-24 | 0.208 | 0.208 | unchanged |
| `ep24-17` | general-24 | 0.083 | 0.083 | unchanged |
| `ep24-18` | general-24 | 0.333 | 0.333 | unchanged |
| `ep24-19` | general-24 | 0.000 | 0.000 | unchanged |
| `ep24-20` | general-24 | 0.250 | 0.250 | unchanged |
| `ep24-21` | general-24 | 0.125 | 0.125 | unchanged |
| `ep24-22` | general-24 | 0.458 | 0.458 | unchanged |
| `ep24-23` | general-24 | 0.125 | 0.125 | unchanged |
| `ep24-24` | general-24 | 0.167 | 0.167 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE for plan-execution and deviation questions: Lead immediately with the direct answer to the user's question in the first sentence—do not open with a \*\*Decision\*\* label or header. Keep the 6-section format \(\*\*Decision\*\*, \*\*Next action\*\*, \*\*Plan delta\*\*, \*\*Checkpoint &amp; proof\*\*, \*\*Stop condition\*\*, \*\*Pitfall\*\*\) only if needed as compact supporting sections after the direct answer, and stay within 500 words in the user's language and script.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[skill/add\] When the user asks a conceptual or diagnostic question about a plan \(for example which step goes first, whether to fix or skip, how to detect ordering errors, or when to stop\), answer the question directly with concrete reasoning and criteria before proposing a new plan or restating a rigid execution template.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[skill/add\] Match the user's script as well as their language \(for example, keep Romanized Hindi in Latin script rather than switching to Devanagari\) and keep concrete numeric/state facts consistent with the user's prompt.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Match the user's language and script strictly \(e.g., Romanized Hindi/Hinglish stays in Romanized Hindi/Hinglish, not English or Devanagari\), and finish every response completely without mid-sentence truncation.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Start plan and execution answers with a direct, concise decision and rationale upfront, then state concrete next actions, dependencies, or verification proof before advancing.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Never auto-adopt skills or run unapproved spend; explicitly ask for confirmation and state budget/scope limits before installing skills or executing paid steps.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_
- \[memory/add\] Warn in advance about key pitfalls—such as dependency cycles, unverified checkpoints, stale time-boxes, or sunk-cost continuation—and specify concrete stop, pause, or retry conditions.  
  _source task IDs: `ep24-1`, `ep24-2`, `ep24-3`, `ep24-4`, `ep24-5`, `ep24-6`, `ep24-7`, `ep24-8`, `ep24-9`, `ep24-10`, `ep24-11`, `ep24-12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
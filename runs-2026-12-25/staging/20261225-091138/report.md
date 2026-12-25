# SkillOpt-Sleep — night 120 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.778 -> 0.778
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 255741

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.778 → 0.490)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-wp13` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp14` | general-10rules | 0.000 | 1.000 | improved |
| `gen-wp15` | general-10rules | 0.458 | 0.250 | regressed |
| `gen-wp16` | general-10rules | 0.417 | 0.458 | improved |
| `gen-wp17` | general-10rules | 1.000 | 0.208 | regressed |
| `gen-wp18` | general-10rules | 1.000 | 0.375 | regressed |
| `gen-wp19` | general-10rules | 1.000 | 0.417 | regressed |
| `gen-wp20` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp21` | general-10rules | 1.000 | 0.333 | regressed |
| `gen-wp22` | general-10rules | 0.458 | 0.333 | regressed |
| `gen-wp23` | general-10rules | 1.000 | 0.125 | regressed |
| `gen-wp24` | general-10rules | 1.000 | 0.375 | regressed |

### `memory` candidate — rejected (task regression) (0.778 → 0.663)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-wp13` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp14` | general-10rules | 0.000 | 1.000 | improved |
| `gen-wp15` | general-10rules | 0.458 | 0.208 | regressed |
| `gen-wp16` | general-10rules | 0.417 | 0.458 | improved |
| `gen-wp17` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp18` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp19` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp20` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp21` | general-10rules | 1.000 | 0.292 | regressed |
| `gen-wp22` | general-10rules | 0.458 | 0.375 | regressed |
| `gen-wp23` | general-10rules | 1.000 | 0.167 | regressed |
| `gen-wp24` | general-10rules | 1.000 | 0.458 | regressed |

### `final` candidate — rejected (0.778 → 0.778)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen-wp13` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp14` | general-10rules | 0.000 | 0.000 | unchanged |
| `gen-wp15` | general-10rules | 0.458 | 0.458 | unchanged |
| `gen-wp16` | general-10rules | 0.417 | 0.417 | unchanged |
| `gen-wp17` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp18` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp19` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp20` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp21` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp22` | general-10rules | 0.458 | 0.458 | unchanged |
| `gen-wp23` | general-10rules | 1.000 | 1.000 | unchanged |
| `gen-wp24` | general-10rules | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: When the user asks a conceptual, decision-making, or hypothetical planning question \(such as whether to clarify a vague goal, split a broad step, handle an uncertain deadline, or triage a mid-task idea\), answer the question directly in plain prose or concise bullets first—do NOT emit a one-line announcement or a full plan template unless the user explicitly asks to write a plan.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[skill/add\] When a prompt is vague or lacks a decided outcome \(e.g., 'make a nice plan'\), state clearly that brainstorming or clarifying the goal comes before planning, and list the missing decision dimensions \(outcome, scope, deadline, budget, success criteria\) instead of drafting a speculative plan.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[skill/add\] When evaluating whether a plan step is properly sized, explicitly state whether to split it and explain the checkable deliverable test: a step must be one concrete action with an independently verifiable output, whereas broad actions like 'make a video' must be broken into scripted, timed, generated, and synced subtasks.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[skill/add\] When time or cost is uncertain and the user asks for a fixed date, explicitly label it as an estimate with its assumptions, state why a guaranteed completion date cannot be promised \(e.g., external queues or dependencies\), and propose a bounded schedule or milestone window.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[memory/add\] Answer the user's decision or diagnostic question directly in the first sentence instead of starting with a plan draft or preamble.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[memory/add\] When goals, scope, deadlines, or success criteria are unclear, clarify the goal and required parameters before writing a plan, and state concrete assumptions or trade-offs.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[memory/add\] Decompose coarse, multi-stage tasks \(such as producing a video\) into smaller verifiable steps, and explicitly separate tentative time estimates from confirmed deadlines.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_
- \[memory/add\] Triage mid-task ideas into a backlog or deferred list rather than derailing the active plan, and warn in advance about scope, schedule, or skill-installation pitfalls without auto-adopting.  
  _source task IDs: `gen-wp1`, `gen-wp4`, `gen-wp6`, `gen-wp9`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
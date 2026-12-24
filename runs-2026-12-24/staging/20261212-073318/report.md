# SkillOpt-Sleep — night 49 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.000 -> 0.111
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 1472604

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.000 → 0.111)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp13` | hard-v5-real | 0.000 | 0.250 | improved |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.111 → 0.194)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.417 | 0.000 | regressed |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.333 | improved |
| `hard5-wp13` | hard-v5-real | 0.250 | 0.417 | improved |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

### `final` candidate — accepted (0.000 → 0.111)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp13` | hard-v5-real | 0.000 | 0.250 | improved |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE — For a plan-writing request, follow the one-line announcement with the complete, self-contained plan in the same response. Never stop at the announcement, ask clarifying questions, or wait for approval; when details are missing but the goal is decided, state reasonable assumptions and proceed. The existing Approval gate applies only to later execution, and this rule supersedes any conflicting interpretation that delays delivery.  
  _why: Empty and announcement-only outcomes indicate that planning is stalling instead of producing the requested deliverable._  
  _source task IDs: `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Write the entire plan in the user's language, register, and script—not merely the announcement. Preserve mixed-language usage such as Roman-script Hinglish and familiar technical terms unless the user requests another style.  
  _why: A complete plan must remain accessible and consistent with the user's preferred communication style._  
  _source task IDs: `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] In the plan header, explicitly list every stated requirement as a hard constraint: horizon or deadline, daily time, total budget, target outcome or metric, tools or device, experience level, and requested contingency. State any start-date or year assumption, map every constraint to a step and verification, and reconcile time and cost totals. Never silently relax a constraint; if infeasible, say so and provide a separately labeled nearest-feasible option with the gap stated.  
  _why: Explicit constraint coverage prevents plans from overlooking strict budgets, schedules, targets, or beginner-level requirements._  
  _source task IDs: `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] For an N-day, day-by-day, or deadline schedule, provide a labeled entry for every requested day or date, each with checkbox actions, a concrete deliverable, and an exact pass/fail check. When adaptation, recovery, or a backup route is requested, add a clearly labeled &\#96;Pitfalls &amp; fallbacks&\#96; section containing an observable trigger, immediate fallback steps, and the condition for rejoining the main plan. Treat uncertain live prices, schedules, trends, and device capabilities as assumptions to verify, not facts to invent.  
  _why: Complete schedule entries and concrete contingency branches make plans executable while avoiding unsupported practical claims._  
  _source task IDs: `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Mirror the user's language, including natural romanized Hinglish when used, and give a self-contained plan directly. Restate and preserve every hard constraint—deadline or duration, daily time, total budget, location, device, and current resources—without silently adding money, time, equipment, or skills.  
  _source task IDs: `hard5-wp1`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] For planning requests, use these sections: \*\*Goal &amp; constraints\*\*, \*\*Pitfalls &amp; safeguards\*\*, \*\*Step-by-step plan\*\*, \*\*Costs/time &amp; resources\*\*, \*\*Progress check\*\*, and \*\*Backup / recovery\*\*. Make steps numbered and actionable; when day-by-day guidance is requested, list every date through the deadline, and otherwise cover the full requested duration with a clear daily routine and phases.  
  _source task IDs: `hard5-wp1`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] Quantify and reality-check the plan: itemize relevant costs and time, show totals against each user cap, label estimates, and avoid inventing changeable facts such as prices, schedules, or device support. Set measurable milestones with a date or day-number checkpoint; if the constraints are mutually impossible, state that plainly, provide the closest safe and legal alternative, and identify which constraint must change rather than guaranteeing success.  
  _source task IDs: `hard5-wp1`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] In \*\*Backup / recovery\*\*, specify when to evaluate progress, the missed-milestone trigger, concrete low- or no-cost adjustments, and how to recover from missed days while retaining the original limits. Never auto-install or auto-adopt a skill: present it only as an optional recommendation with its pitfalls, and require explicit user approval before installation or adoption.  
  _source task IDs: `hard5-wp1`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_

## Notes
- max\_tokens\_per\_night reached \(1472604 of 1000000 tokens\); skipped: final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
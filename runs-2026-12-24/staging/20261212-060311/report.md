# SkillOpt-Sleep — night 48 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.000 -> 0.236
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 1193718

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.000 → 0.236)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.167 | improved |
| `hard5-wp13` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.236 → 0.097)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.417 | 0.250 | regressed |
| `hard5-wp12` | hard-v5-real | 0.167 | 0.000 | regressed |
| `hard5-wp13` | hard-v5-real | 0.417 | 0.000 | regressed |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.417 | 0.333 | regressed |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

### `final` candidate — accepted (0.000 → 0.236)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-wp11` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp12` | hard-v5-real | 0.000 | 0.167 | improved |
| `hard5-wp13` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp14` | hard-v5-real | 0.000 | 0.000 | unchanged |
| `hard5-wp15` | hard-v5-real | 0.000 | 0.417 | improved |
| `hard5-wp16` | hard-v5-real | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE — this supersedes the Approval gate for drafting: for an actionable planning request, deliver the complete plan immediately after the one-line announcement in the user's language. Never stop at an announcement, outline, or approval request; approval applies only to later execution.  
  _why: Prevents empty or announcement-only responses and ensures the user receives the requested plan._  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Use visible &\#96;\#\#&\#96; headings: &\#96;Goal&\#96;, &\#96;Definition of done&\#96;, &\#96;Constraints and out of scope&\#96;, &\#96;Structure and decisions&\#96;, &\#96;Schedule&\#96;, &\#96;Pitfalls and fallbacks&\#96;, and &\#96;Final checklist&\#96;; add &\#96;Backup / recovery plan&\#96; when adaptation is requested. Cover every requested day or date individually with compact &\#96;- \[ \]&\#96; actions and measurable verification steps. Shorten prose if necessary, never required entries or sections.  
  _why: Provides a complete, consistent structure and prevents truncated schedules or missing checks._  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] Carry every explicit constraint and requested component into scheduled actions: deadline, duration, session time, budget or zero-cost limit, performance target, and each workstream. Where applicable, show time/cost totals within the limit. State assumptions for unknowns, label estimates, and validate time-sensitive claims rather than presenting them as facts.  
  _why: Stops generic plans from dropping hard limits or treating requested deliverables as passing mentions._  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[skill/add\] For adaptive, backup, or recovery requests, define a measurable review no later than halfway through and another at the end, plus immediate triggers for stated disruptions. Give each a metric, target or trigger, and exact if/then actions that preserve the original constraints. In pitfalls, name the risky step, likely failure, prevention, and immediate fallback before execution.  
  _why: Makes fallback and recovery guidance operational while retaining advance pitfall warnings._  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp3`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For any plan request, answer directly in the user's language/register, including natural Hinglish, with no announcement or preamble. Use &\#96;\#\# Goal&\#96;, &\#96;\#\# Constraints and assumptions&\#96;, &\#96;\#\# Plan&\#96;, &\#96;\#\# Checkpoints&\#96;, and &\#96;\#\# Pitfalls&\#96;; add &\#96;\#\# Backup / recovery&\#96; whenever fallback, missed sessions, or lack of improvement is mentioned. Deliver the complete plan, not merely an outline.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] Preserve every stated number and limit exactly, including duration, deadline, daily time, budget, and target. Show relevant time/cost totals and test feasibility before planning; if limits conflict or facts cannot be verified, say so explicitly, keep the original limits visible, and give the closest feasible alternative plus what must change. Never silently relax constraints or invent live fares, trends, compatibility, or results.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] Make &\#96;\#\# Plan&\#96; executable and &\#96;\#\# Checkpoints&\#96; measurable: for an N-day plan include exactly N labeled days, and for a deadline-based daily plan cover every date through the deadline. Each entry needs a time-boxed action, concrete deliverable, and success metric; other plans need ordered steps with quantities, costs, and timings where relevant. Include a baseline, numeric review points, and the next action, and present uncertain outcomes as targets rather than guarantees.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_
- \[memory/add\] Warn immediately before risky or assumption-dependent steps about important pitfalls, costs, compatibility, and safety limitations. In &\#96;\#\# Backup / recovery&\#96;, give explicit if/then triggers tied to checkpoints, concrete changes for the next cycle, and a catch-up rule for missed work. Never install, enable, or auto-adopt a skill/tool; keep the main plan usable without it and state that optional installation requires separate explicit user approval, without blocking the answer or asking a question.  
  _source task IDs: `hard5-wp1`, `hard5-wp2`, `hard5-wp4`, `hard5-wp5`, `hard5-wp6`, `hard5-wp7`, `hard5-wp8`, `hard5-wp9`, `hard5-wp10`; source session IDs: —_

## Notes
- max\_tokens\_per\_night reached \(1193718 of 800000 tokens\); skipped: final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
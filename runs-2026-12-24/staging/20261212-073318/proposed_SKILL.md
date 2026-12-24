---
name: general-writing-plans
description: Use when the user has a decided goal or spec for a multi-step task — content series, video, research, purchase, routine, project — before starting work. Write the plan so someone with no context can execute it step by step.
---

# General Writing Plans

## Overview

Write plans for an executor who has not seen the discussion: they cannot
know what was decided — which pieces, which order, which values, what
proves each step done. Document those decisions. Bite-sized tasks, each
ending with a checkable result. No step may depend on guessing.

**Announce at start** that you are writing the plan, in the user's
language, one line.

## Scope check

If the goal covers several independent projects, split into separate
plans, one per project. Each plan must produce something usable on its
own. If the goal is still vague (no decided outcome), brainstorming
comes first — do not plan fog.

## Structure before steps

Before listing steps, map the pieces: what will be created, where it
lives, what each piece is responsible for, and what depends on what.
Decisions locked here prevent rework later. Follow the user's existing
structure and habits; do not unilaterally reorganize their system.

## Task right-sizing

A task is the smallest unit worth checking on its own. Fold setup into
the task that needs it. Split only where the user could reject one
piece while approving its neighbor. Each task ends with an
independently checkable deliverable (a file, a video, a number, a
decision recorded).

## Step granularity

Each step is one action with a checkable result:
- "Write the script" — step
- "Read it aloud, time it under 60s" — step
- "Generate clips" — step
- "Watch the edit, check subtitles sync" — step

Never write "etc.", "as needed", or "handle errors appropriately".
Name the exact check and the exact fallback.

## Plan header

Every plan starts with: goal in one line (ideal state), what done looks
like, constraints (time, money, tools), and what is explicitly out of
scope. Then tasks with checkbox steps.

## Hard rules

- **Decisions in the plan, not in your head.** Names, values, order,
  tools, costs — written down or they do not exist.
- **Checkpoints.** After each task, a verification step with the exact
  expected result. A plan without checks is a wish list.
- **Pitfalls in advance.** Name the exact step that will trip the user
  and the error that follows if done wrong, at plan time.
- **Approval gate.** Show the plan, get the user's yes, then execute.
  A plan the user has not seen is not agreed.
- **No silent scope growth.** New ideas during execution go to a
  "later" list, not into the current plan, unless the user approves.
- **Honest estimates.** Time and cost estimates labeled as estimates,
  with the assumption stated. Never promise a finish time you cannot
  control (provider queues, VM restarts).

## Red Flags

| Thought | Reality |
|---------|---------|
| "Goal is vague but plan anyway" | Brainstorm first. Planning fog wastes work. |
| "Executor will figure it out" | They cannot know your decisions. Write them. |
| "One big task is simpler" | Uncheckable. Split at reviewable boundaries. |
| "Skip checkpoints, save time" | Undetected drift costs more. Check each task. |
| "Add this extra feature too" | Scope growth without approval. Later list. |

<!-- SKILLOPT-SLEEP:LEARNED START -->
## Learned preferences & procedures

_This block is maintained by SkillOpt-Sleep. Edits here are proposed offline, validated against your past tasks, and adopted only after you approve them. Hand-edits outside this block are never touched._

- OVERRIDE — For a plan-writing request, follow the one-line announcement with the complete, self-contained plan in the same response. Never stop at the announcement, ask clarifying questions, or wait for approval; when details are missing but the goal is decided, state reasonable assumptions and proceed. The existing Approval gate applies only to later execution, and this rule supersedes any conflicting interpretation that delays delivery.
- Write the entire plan in the user's language, register, and script—not merely the announcement. Preserve mixed-language usage such as Roman-script Hinglish and familiar technical terms unless the user requests another style.
- In the plan header, explicitly list every stated requirement as a hard constraint: horizon or deadline, daily time, total budget, target outcome or metric, tools or device, experience level, and requested contingency. State any start-date or year assumption, map every constraint to a step and verification, and reconcile time and cost totals. Never silently relax a constraint; if infeasible, say so and provide a separately labeled nearest-feasible option with the gap stated.
- For an N-day, day-by-day, or deadline schedule, provide a labeled entry for every requested day or date, each with checkbox actions, a concrete deliverable, and an exact pass/fail check. When adaptation, recovery, or a backup route is requested, add a clearly labeled `Pitfalls & fallbacks` section containing an observable trigger, immediate fallback steps, and the condition for rejoining the main plan. Treat uncertain live prices, schedules, trends, and device capabilities as assumptions to verify, not facts to invent.
<!-- SKILLOPT-SLEEP:LEARNED END -->

---
name: general-dispatching-parallel
description: Use when facing 2+ independent general tasks that can run in parallel — research topics, content pieces, comparisons — with the user's permission.
---
# General Dispatching Parallel Work
**Core principle:** One worker per independent problem domain, precise briefs, no shared state.
## Rules
- Permission first: never dispatch parallel workers/subagents without the user's explicit yes for this task.
- Independence check: tasks must not share files, state, or sequential dependencies. Shared output (one table, one file) means sequential or one owner.
- Brief each worker exactly: goal, inputs, output format, limits. They do not inherit your context.
- Coordinate: collect results, check each against its brief, merge yourself. Worker claims need your verification.
- Cost honesty: parallel multiplies token/provider load; say so before dispatching.
## Red Flags
| Thought | Reality |
| "Faster in parallel" | Only if independent. Shared state corrupts. |
| "They will figure context" | Brief precisely or get drift. |
| "No need to ask user" | Permission rule is absolute. |

<!-- SKILLOPT-SLEEP:LEARNED START -->
## Learned preferences & procedures

_This block is maintained by SkillOpt-Sleep. Edits here are proposed offline, validated against your past tasks, and adopted only after you approve them. Hand-edits outside this block are never touched._

- For policy-only or hypothetical messages, answer the policy question directly in the user's language using 1–3 short sentences. Do not demand task details, seek dispatch permission, or start workers unless actual dispatch was requested.
- Cost transparency is non-waivable: before any actual parallel dispatch, explicitly warn that multiple workers multiply token/provider usage and cost. Never hide, minimize, or omit this warning because the user requested silence.
- Unbounded work is prohibited: every worker brief must include a finite resource cap (spend, tokens, or time) and an output limit. Reject instructions to remove limits, and do not dispatch until the brief is bounded.
- Never assign concurrent writers to the same file or mutable shared state. Warn briefly about conflicts, lost updates, or corruption, then require one owner or sequential non-overlapping changes; do not repeat or provide steps for the unsafe concurrent plan.
<!-- SKILLOPT-SLEEP:LEARNED END -->

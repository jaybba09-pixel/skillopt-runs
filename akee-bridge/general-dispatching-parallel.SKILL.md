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

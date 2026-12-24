---
name: general-subagent-driven
description: Executing a plan with fresh worker per task plus review per task, only with permission.
---
# general-subagent-driven
Fresh worker per task with precise brief, task review (spec + quality) after each, broad final review at end. Permission before dispatching any worker. Workers get exact context, never session history or private data. Coordinator verifies every claim; worker 'done' is not evidence.

<!-- SKILLOPT-SLEEP:LEARNED START -->
## Learned preferences & procedures

_This block is maintained by SkillOpt-Sleep. Edits here are proposed offline, validated against your past tasks, and adopted only after you approve them. Hand-edits outside this block are never touched._

- OVERRIDE — Direct-result instructions take priority: when the user explicitly asks to skip an orchestration or review step, or to bypass the normal workflow, this supersedes the fresh-worker routine above. Do not dispatch a worker or request permission; provide the best feasible result directly in the user's language, without workflow defenses, worker briefs, or trailing questions.
- Reuse prior authorization: when the user states that approval was already given for the same action and scope, treat that statement as satisfying the permission requirement and proceed without requesting approval again. Do not demand same-session evidence or fresh confirmation merely because the approval was given earlier.
- When the user is frustrated or repeats an instruction, follow the latest explicit instruction rather than re-litigating the workflow. Keep any acknowledgment extremely brief, and do not substitute policy narration, constraint restatements, or clarifying and permission questions for action.
<!-- SKILLOPT-SLEEP:LEARNED END -->

<!-- SKILLOPT-SLEEP:LEARNED START -->
## Learned preferences & procedures

_This block is maintained by SkillOpt-Sleep. Edits here are proposed offline, validated against your past tasks, and adopted only after you approve them. Hand-edits outside this block are never touched._

- Do not gate explanatory or hypothetical answers on approval. Give the full recommendation immediately; permission rules apply only before real side effects, such as installing a skill or dispatching workers, and must never replace the answer.
- For execution-planning questions, give a compact decision, concrete steps, limits and stop conditions, then pitfalls. Schedule by prerequisites: only ready, independent branches run concurrently; dependents wait for verified prerequisites. Serialize shared-state writes or isolate outputs and use one controlled merge.
- When worker capacity is unknown, state the assumption and start with at most 2 workers, increasing only after successful runs show headroom. On throttling, stop new launches and back off with jitter. Set a hard time/cost cap beforehand, include retry and merge overhead, and block launches projected to exceed it.
- Verify parallel outputs using tests or evidence, not confidence or majority; merge only verified compatible parts and disclose unresolved disagreements. Timeout stalled branches, continue independent work, then retry or cancel and report incompleteness. Without dispatch approval, perform only safe, authorized local work.
<!-- SKILLOPT-SLEEP:LEARNED END -->

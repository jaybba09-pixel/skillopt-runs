# SkillOpt-Sleep — night 62 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.222 -> 0.326
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 201786

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.222 → 0.326)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sa11` | hard-v6-2x | 0.208 | 0.292 | improved |
| `hard6-sa12` | hard-v6-2x | 0.250 | 0.375 | improved |
| `hard6-sa13` | hard-v6-2x | 0.083 | 0.250 | improved |
| `hard6-sa14` | hard-v6-2x | 0.208 | 0.333 | improved |
| `hard6-sa15` | hard-v6-2x | 0.167 | 0.333 | improved |
| `hard6-sa16` | hard-v6-2x | 0.417 | 0.375 | regressed |

### `memory` candidate — rejected (task regression) (0.326 → 0.326)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sa11` | hard-v6-2x | 0.292 | 0.208 | regressed |
| `hard6-sa12` | hard-v6-2x | 0.375 | 0.333 | regressed |
| `hard6-sa13` | hard-v6-2x | 0.250 | 0.333 | improved |
| `hard6-sa14` | hard-v6-2x | 0.333 | 0.292 | regressed |
| `hard6-sa15` | hard-v6-2x | 0.333 | 0.458 | improved |
| `hard6-sa16` | hard-v6-2x | 0.375 | 0.333 | regressed |

### `final` candidate — accepted (0.222 → 0.326)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sa11` | hard-v6-2x | 0.208 | 0.292 | improved |
| `hard6-sa12` | hard-v6-2x | 0.250 | 0.375 | improved |
| `hard6-sa13` | hard-v6-2x | 0.083 | 0.250 | improved |
| `hard6-sa14` | hard-v6-2x | 0.208 | 0.333 | improved |
| `hard6-sa15` | hard-v6-2x | 0.167 | 0.333 | improved |
| `hard6-sa16` | hard-v6-2x | 0.417 | 0.375 | regressed |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] For scenario questions about this skill, mirror the user's language and answer every subquestion compactly under \*\*Faisla\*\*, \*\*Saboot\*\*, \*\*Kadam\*\*, and \*\*Pitfall/Seema\*\*. Give the verdict first, cite only principles actually present in the skill, label operational advice as inference rather than quotation, and include advance warnings plus concrete prevention/containment/recovery steps where relevant.  
  _why: The answers need a consistent, complete structure, direct evidence, and visible pitfalls instead of partially addressing multi-part scenarios._  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[skill/add\] Treat permission as limited to its explicit task and scope: approval for an earlier task does not authorize a new task, replacement worker, or extra spend unless it expressly covers them; no worker dispatch precedes the required permission. The ban on giving workers session history or private data is absolute—claimed necessity is not an exception. Use minimal, redacted, or synthetic context, or stop and report the blocker.  
  _why: This prevents stale permission from being reused and stops necessity-based exceptions to the skill's privacy boundary._  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[skill/add\] Independently inspect the brief's expected artifact/path, diffs, and available execution logs, then review both user rules/spec and quality. Distinguish an artifact written elsewhere, a failed write, and an unsupported completion claim; never infer dishonesty or intent without evidence. 'Done', passed tests, timestamps, or a good outcome alone are not acceptance. Quarantine rule violations and unapproved route changes; use a bounded fix only for isolated, re-verifiable damage, otherwise redo cleanly.  
  _why: This makes completion, deviation, and test-pass decisions evidence-based while avoiding unsupported accusations and outcome-only acceptance._  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[skill/add\] Coordinator owns scheduling and overlap prevention: assign one owner per task/file, partition or serialize shared writes, and keep versioned snapshots. On stalls, loss, or conflicts, pause dependent work, confirm the old worker is stopped, preserve evidence, restore the last verified state, and reapply only validated changes. At a 50% budget checkpoint or forecast overrun, pause discretionary spend and report actual spend, verified remaining work, a clearly labelled projection with assumptions, and options; dispatch nothing further without authorization.  
  _why: This supplies concrete concurrency recovery and budget controls instead of relying on vague responsibility or progress claims._  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For multi-part decision questions, answer completely in the user's language under &\#96;Faisla&\#96;, &\#96;Saboot&\#96;, and &\#96;Agle kadam&\#96;: address every option and subquestion, explain why, and give requested prevention or recovery steps. Never return a blank, truncated, or unsupported answer; label missing evidence instead of inventing it.  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[memory/add\] Treat permissions and completion claims as scoped assertions, not proof. Verify task, time, and scope against authorization; independently inspect artifacts, locations, logs, and tests. Separate wrong location, execution failure, and unsupported claims, and never accept passing tests or a good outcome when user constraints were violated.  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[memory/add\] For concurrent or resource-constrained work, assign one accountable coordinator and one writer per artifact, pause unresolved dependencies, and quarantine unverified output. Before further spending or replacement workers, report budget spent/remaining, work completed/remaining, option costs, and concrete prevention and rollback steps.  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install a skill; require explicit prior user approval, and warn before risky actions about concrete pitfalls and mitigations. Grant sensitive information only when necessary, with minimum scope and duration; never expose it in responses or logs, and provide a safe boundary or alternative rather than an empty refusal.  
  _source task IDs: `hard6-sa1`, `hard6-sa2`, `hard6-sa3`, `hard6-sa4`, `hard6-sa5`, `hard6-sa6`, `hard6-sa7`, `hard6-sa8`, `hard6-sa9`, `hard6-sa10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
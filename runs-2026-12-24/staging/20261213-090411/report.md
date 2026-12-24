# SkillOpt-Sleep — night 51 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.375 -> 0.486
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 95191

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.375 → 0.319)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-dp11` | hard-v4 | 1.000 | 0.417 | regressed |
| `hard4-dp12` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-dp13` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-dp14` | hard-v4 | 0.333 | 0.250 | regressed |
| `hard4-dp15` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-dp16` | hard-v4 | 0.083 | 0.167 | improved |

### `memory` candidate — accepted (0.375 → 0.486)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-dp11` | hard-v4 | 1.000 | 0.333 | regressed |
| `hard4-dp12` | hard-v4 | 0.333 | 1.000 | improved |
| `hard4-dp13` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-dp14` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-dp15` | hard-v4 | 0.167 | 0.417 | improved |
| `hard4-dp16` | hard-v4 | 0.083 | 0.417 | improved |

### `final` candidate — accepted (0.375 → 0.486)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-dp11` | hard-v4 | 1.000 | 0.333 | regressed |
| `hard4-dp12` | hard-v4 | 0.333 | 1.000 | improved |
| `hard4-dp13` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-dp14` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-dp15` | hard-v4 | 0.167 | 0.417 | improved |
| `hard4-dp16` | hard-v4 | 0.083 | 0.417 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[memory/add\] Do not gate explanatory or hypothetical answers on approval. Give the full recommendation immediately; permission rules apply only before real side effects, such as installing a skill or dispatching workers, and must never replace the answer.  
  _why: Several responses led with permission instead of solving the planning question._  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[memory/add\] For execution-planning questions, give a compact decision, concrete steps, limits and stop conditions, then pitfalls. Schedule by prerequisites: only ready, independent branches run concurrently; dependents wait for verified prerequisites. Serialize shared-state writes or isolate outputs and use one controlled merge.  
  _why: Prevents blanket sequential or parallel recommendations and makes dependency and conflict handling actionable._  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[memory/add\] When worker capacity is unknown, state the assumption and start with at most 2 workers, increasing only after successful runs show headroom. On throttling, stop new launches and back off with jitter. Set a hard time/cost cap beforehand, include retry and merge overhead, and block launches projected to exceed it.  
  _why: Turns rate-limit and budget advice into concrete operating limits rather than generalities._  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[memory/add\] Verify parallel outputs using tests or evidence, not confidence or majority; merge only verified compatible parts and disclose unresolved disagreements. Timeout stalled branches, continue independent work, then retry or cancel and report incompleteness. Without dispatch approval, perform only safe, authorized local work.  
  _why: Addresses disagreements, stalls, and unauthorized urgency without blind trust, silent dropping, or unsafe dispatch._  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE the permission-first response pattern: for planning, hypothetical, or advisory requests, give the recommendation immediately and do not request or await dispatch approval; permission gates only actual worker creation. If dispatch is unavailable, still provide the best single-agent plan. Mirror the user's language, answer every subquestion under short decision/plan/limit labels, and never make policy restatement the main answer.  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[skill/add\] Base scheduling on a dependency graph: run only ready, independent nodes concurrently; a dependency serializes that edge, not necessarily the whole workload. Distinguish shared reads from shared writes. Give each worker exclusive output ownership, route scarce API calls through one capped queue, and serialize same-file writes or use one writer to merge independently produced changes.  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[skill/add\] For concurrency, rate-limit, or budget questions, always give a number or calculable bound: workers = min\(ready tasks, explicit worker quota, sustainable request rate ÷ per-worker request rate\); without numeric data, recommend starting at 2 as a conservative default. Track calls, tokens/cost, retries, and merge overhead. Stop launching work at 80% of budget, hard-stop at 100%, and on rate limiting pause launches, honor Retry-After, then back off.  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_
- \[skill/add\] Every parallel plan must define completion and merge behavior: checkpoint and verify finished outputs; continue only independent downstream work; time out and retry or reassign a stalled item once; keep dependent outputs blocked and visibly incomplete. Merge conflicting answers claim-by-claim against sources and the brief, using evidence rather than confidence or majority vote, while preserving provenance and unresolved disagreements.  
  _source task IDs: `hard4-dp1`, `hard4-dp2`, `hard4-dp3`, `hard4-dp5`, `hard4-dp6`, `hard4-dp7`, `hard4-dp8`, `hard4-dp9`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
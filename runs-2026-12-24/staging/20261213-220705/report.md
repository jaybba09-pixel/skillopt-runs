# SkillOpt-Sleep — night 59 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.264 -> 0.264
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 405781

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.264 → 0.035)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sd11` | hard-v6-2x | 0.167 | 0.000 | regressed |
| `hard6-sd12` | hard-v6-2x | 0.333 | 0.000 | regressed |
| `hard6-sd13` | hard-v6-2x | 0.292 | 0.000 | regressed |
| `hard6-sd14` | hard-v6-2x | 0.250 | 0.000 | regressed |
| `hard6-sd15` | hard-v6-2x | 0.333 | 0.000 | regressed |
| `hard6-sd16` | hard-v6-2x | 0.208 | 0.208 | unchanged |

### `memory` candidate — rejected (task regression) (0.264 → 0.215)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sd11` | hard-v6-2x | 0.167 | 0.208 | improved |
| `hard6-sd12` | hard-v6-2x | 0.333 | 0.375 | improved |
| `hard6-sd13` | hard-v6-2x | 0.292 | 0.292 | unchanged |
| `hard6-sd14` | hard-v6-2x | 0.250 | 0.375 | improved |
| `hard6-sd15` | hard-v6-2x | 0.333 | 0.042 | regressed |
| `hard6-sd16` | hard-v6-2x | 0.208 | 0.000 | regressed |

### `final` candidate — rejected (0.264 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-sd11` | hard-v6-2x | 0.167 | 0.167 | unchanged |
| `hard6-sd12` | hard-v6-2x | 0.333 | 0.333 | unchanged |
| `hard6-sd13` | hard-v6-2x | 0.292 | 0.292 | unchanged |
| `hard6-sd14` | hard-v6-2x | 0.250 | 0.250 | unchanged |
| `hard6-sd15` | hard-v6-2x | 0.333 | 0.333 | unchanged |
| `hard6-sd16` | hard-v6-2x | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and script. Open with the exact requested deliverable—the first test, starting point, or yes/no verdict—in 1–2 sentences, including the reason. Do not open by quoting the Iron Law, restating the prompt, or explaining generic debugging philosophy.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[skill/add\] Use this compact default structure, translating the labels into the user's language: \*\*First test\*\* \(safe action and measurements\), \*\*Isolation\*\* \(at most 6 ordered, one-variable checks\), \*\*Decision rule\*\* \(what each outcome supports or rules out\), \*\*Fix &amp; verify\*\* \(conditional until the cause is confirmed\), and \*\*Pitfalls\*\*. This compact format overrides any tendency to be exhaustive; omit generic theory and repeated phase descriptions.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[skill/add\] Make the diagnosis falsifiable: explicitly name the competing hypotheses, and for each check state the single variable changed, the baseline or controls kept constant, the evidence to record \(exact error text and relevant timestamps, IDs, or counts\), and how each possible result changes the diagnosis. Never present an unconfirmed cause as fact or claim a test was run when only instructions were provided.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[skill/add\] Preserve evidence before any restart, reset, retry loop, or setting change, and never suggest an action the user explicitly forbade. Apply the smallest cause-directed fix, then verify both that the original symptom is gone and that the core workflow still works. Put a warning immediately before any step risking data loss, added cost/rate limits, or service interruption; never install or adopt a skill without explicit user approval.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[memory/add\] For troubleshooting or A/B diagnosis, open with the direct answer and the single first test; if the cause is not yet determinable, say so instead of guessing. Then give an ordered plan that changes one variable at a time, with the evidence to capture, the observation supporting each hypothesis, and the next branch. Recommend a fix only after evidence distinguishes the hypotheses.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[memory/add\] Answer every explicit sub-question in the user's language using a compact, complete structure: answer, test steps, interpretation, then safest next action. Include concrete commands, queries, or metrics when available; avoid slogans, repetition, and exhaustive generic checklists, and never leave the response incomplete.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[memory/add\] Before state-changing or potentially destructive advice, warn about the main pitfall in advance and provide a read-only baseline, relevant backup or log preservation, a stop condition, and rollback where applicable. Do not treat blind retries, restarts, or circumvention of service and platform restrictions as diagnosis.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_
- \[memory/add\] Never automatically adopt, install, or enable a skill, tool, dependency, or workflow change. Present it as optional with prerequisites and pitfalls, and proceed with installation only after explicit user approval.  
  _source task IDs: `hard6-sd1`, `hard6-sd2`, `hard6-sd3`, `hard6-sd4`, `hard6-sd5`, `hard6-sd6`, `hard6-sd7`, `hard6-sd8`, `hard6-sd9`, `hard6-sd10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
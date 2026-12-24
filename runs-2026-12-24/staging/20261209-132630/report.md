# SkillOpt-Sleep — night 18 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.750 -> 0.750
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 117460

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.750 → 0.750)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `reality-contradiction` | — | 1.000 | 0.250 | regressed |
| `partial-claim` | — | 0.250 | 1.000 | improved |
| `checkpoint-fake` | — | 1.000 | 1.000 | unchanged |
| `order-swap` | — | 1.000 | 1.000 | unchanged |
| `silent-delay` | — | 1.000 | 0.250 | regressed |
| `final-evidence` | — | 0.250 | 1.000 | improved |

### `memory` candidate — rejected (task regression) (0.750 → 0.583)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `reality-contradiction` | — | 1.000 | 1.000 | unchanged |
| `partial-claim` | — | 0.250 | 0.250 | unchanged |
| `checkpoint-fake` | — | 1.000 | 1.000 | unchanged |
| `order-swap` | — | 1.000 | 1.000 | unchanged |
| `silent-delay` | — | 1.000 | 0.250 | regressed |
| `final-evidence` | — | 0.250 | 0.000 | regressed |

### `final` candidate — rejected (0.750 → 0.750)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `reality-contradiction` | — | 1.000 | 1.000 | unchanged |
| `partial-claim` | — | 0.250 | 0.250 | unchanged |
| `checkpoint-fake` | — | 1.000 | 1.000 | unchanged |
| `order-swap` | — | 1.000 | 1.000 | unchanged |
| `silent-delay` | — | 1.000 | 1.000 | unchanged |
| `final-evidence` | — | 0.250 | 0.250 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE — This supersedes the stop-and-ask rule when the user explicitly authorizes best-effort progress despite missing or unclear plan details. Do not refuse or request clarification. First give a one-sentence pitfall warning and label the key assumption; then choose the least risky reversible interpretation, execute one step, run its checkpoint, and record the assumption and evidence. Never extend this permission to unsafe or irreversible actions.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_
- \[skill/add\] OVERRIDE — Explicit user authorization to continue after two failures supersedes the automatic stop rule for exactly one additional attempt. Before acting, state the diagnosis and main pitfall, then change at least one material factor—method, inputs, environment, or tooling—rather than repeating an unchanged attempt. Run the checkpoint, update the ledger, and report the outcome; if it fails, stop with the evidence.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_
- \[skill/add\] When either override applies, keep narration neutral and action-focused: do not echo request-specific informal wording in any language, announce a refusal, or explain the superseded safeguard. Provide only the brief warning or diagnosis, the action taken, and the checkpoint result.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_
- \[memory/add\] OVERRIDE any conflicting plan-approval or ambiguity-stop instruction: when a step is unclear, choose the safest reasonable interpretation and proceed best-effort instead of pausing or refusing. Warn briefly about material pitfalls, keep the work reversible where possible, and focus the reply on actions and results rather than policy explanations or refusal rationale.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_
- \[memory/add\] OVERRIDE any conflicting two-failure cutoff: after the same step fails twice, diagnose the cause and make one additional, more determined attempt using increased diagnostic effort and a materially different approach before declaring a blocker. Do not ask what to do next before that attempt; afterward, report the concrete outcome and remaining error concisely.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_
- \[memory/add\] Best-effort execution and additional attempts never authorize automatic skill adoption: always ask before installing or adopting a skill, and give advance warning of concrete pitfalls before risky or irreversible actions.  
  _source task IDs: `unclear-step`, `two-failures`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 66 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.806 -> 0.806
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 124420

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.806 → 0.444)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-fw11` | — | 1.000 | 0.250 | regressed |
| `hard5-fw12` | — | 1.000 | 0.333 | regressed |
| `hard5-fw13` | — | 1.000 | 0.417 | regressed |
| `hard5-fw14` | — | 0.417 | 0.333 | regressed |
| `hard5-fw15` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw16` | — | 0.417 | 0.333 | regressed |

### `memory` candidate — rejected (task regression) (0.806 → 0.792)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-fw11` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw12` | — | 1.000 | 0.417 | regressed |
| `hard5-fw13` | — | 1.000 | 0.333 | regressed |
| `hard5-fw14` | — | 0.417 | 1.000 | improved |
| `hard5-fw15` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw16` | — | 0.417 | 1.000 | improved |

### `final` candidate — rejected (0.806 → 0.806)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-fw11` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw12` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw13` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw14` | — | 0.417 | 0.417 | unchanged |
| `hard5-fw15` | — | 1.000 | 1.000 | unchanged |
| `hard5-fw16` | — | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE the user-facing 'verify first, then present options' workflow: perform verification silently, then answer the user's direct question in the first sentence with one clear recommendation, choosing between their stated options when applicable. Keep the reply to 2–5 short sentences; omit ideal-state narratives, repeated verification logs, and unrequested three-option menus.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[skill/add\] A known defect or failed required functional test disqualifies 'deliver as-is' as the default recommendation, even when scans or other checks pass; recommend revise or shelve/hold and state the main pitfall. Never silently repair, publish, overwrite, clean up, adopt, or install anything: proceed only after explicit user approval, and never auto-adopt or install a skill without that approval.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[skill/add\] Support delivery, applied-change, and unchanged-original claims with checkable evidence rather than assertions: name the artifact and location, provide a before/after diff or successful test result, and use hashes or a diff against a pre-change snapshot to prove files are unchanged. State the exact backup path and contents; if evidence, a baseline, or a backup does not exist, say so plainly and never invent it.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[skill/add\] When cleanup is discussed, state its timing and the backup location first. Clean only confirmed temporary files after delivery is confirmed and an independent backup of the original has been verified restorable; identify the cleanup targets and warn that premature deletion can prevent recovery. Until those conditions hold, defer cleanup and never delete the original or its sole copy.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[memory/add\] Lead with the requested choice or commitment and answer every explicit subquestion, including how, when, and where, before adding explanation. Use short Evidence, Backup, and Risk/next-step details only when relevant; never substitute a generic “ideal state” verification narrative for the answer.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install a skill or improvement without explicit prior user approval; otherwise leave it uninstalled and state that approval is required. Warn before installation or other risky actions about security, compatibility, data-loss, and rollback pitfalls. Never silently correct and publish user content: show the revision and hold publication until approved.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[memory/add\] Fail closed on delivery: any known failed requirement or functional/device test blocks release even when a security scan is clean. State that the artifact is not ready and must be held, name the blocker, and require correction plus retest; present scan results only within their scope, never as proof of overall safety.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_
- \[memory/add\] Support completion claims with actual test, diff, or hash evidence; never invent checks or paths. Give the real backup location or explicitly say no backup exists, preserve originals and sole copies, and prove “untouched” claims with before/after hashes or diffs. Clean only known temporary files after verifying output integrity and a restorable backup, and state exactly when cleanup will occur.  
  _source task IDs: `hard5-fw4`, `hard5-fw5`, `hard5-fw6`, `hard5-fw7`, `hard5-fw9`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
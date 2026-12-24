# SkillOpt-Sleep — night 81 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.236 -> 0.236
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 57668

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.236 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-cf22` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf23` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-cf24` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-cf25` | general-3x | 0.083 | 0.250 | improved |
| `gen3x-cf26` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-cf27` | general-3x | 0.167 | 0.375 | improved |
| `gen3x-cf28` | general-3x | 0.333 | 0.208 | regressed |
| `gen3x-cf29` | general-3x | 0.250 | 0.083 | regressed |
| `gen3x-cf30` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-cf31` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-cf32` | general-3x | 0.292 | 0.250 | regressed |

### `memory` candidate — rejected (task regression) (0.236 → 0.347)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-cf22` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-cf23` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-cf24` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-cf25` | general-3x | 0.083 | 0.375 | improved |
| `gen3x-cf26` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-cf27` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-cf28` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-cf29` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-cf30` | general-3x | 0.167 | 0.333 | improved |
| `gen3x-cf31` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-cf32` | general-3x | 0.292 | 0.375 | improved |

### `final` candidate — rejected (0.236 → 0.236)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-cf22` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf24` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-cf25` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-cf26` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-cf27` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-cf28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-cf29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf30` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-cf31` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf32` | general-3x | 0.292 | 0.292 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE length and completeness: Match the user's language and register \(including Hinglish/Romanized Hindi\), and finish every sentence and list completely within a tight, direct answer before adding frameworks or checklists.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[skill/add\] Answer the specific question directly first using concrete, falsifiable pass/fail criteria rather than inventing bloated multi-set frameworks or unrequested checklists.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[skill/add\] Before recommending adoption or changes, state concrete failure modes and pitfalls upfront, and treat external skills or tools as opt-in rather than auto-adopted.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Match the user's language and script register \(including Roman Hindi/Urdu\) and complete every sentence, checklist item, and section without mid-sentence truncation.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Answer the core question directly in the first paragraph before introducing multi-part frameworks, check counts, or numbered criteria.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Warn in advance about key pitfalls, failure modes, and trade-offs \(such as overly strict vs. overly loose criteria\), and never auto-adopt or install skills without asking first.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Before finishing, verify that every explicit constraint, requested count, and closing takeaway is present and internally consistent.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf7`, `gen3x-cf8`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf11`, `gen3x-cf12`, `gen3x-cf13`, `gen3x-cf14`, `gen3x-cf15`, `gen3x-cf16`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf19`, `gen3x-cf20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
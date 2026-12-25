# SkillOpt-Sleep — night 103 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.128 -> 0.128
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 103559

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.128 → 0.257)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-cf22` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-cf23` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-cf24` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-cf25` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-cf26` | general-3x | 0.125 | 0.458 | improved |
| `gen3x-cf27` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-cf28` | general-3x | 0.250 | 0.125 | regressed |
| `gen3x-cf29` | general-3x | 0.000 | 0.125 | improved |
| `gen3x-cf30` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-cf31` | general-3x | 0.042 | 0.417 | improved |
| `gen3x-cf32` | general-3x | 0.333 | 0.375 | improved |

### `memory` candidate — rejected (task regression) (0.128 → 0.306)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.083 | 0.292 | improved |
| `gen3x-cf22` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-cf23` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-cf24` | general-3x | 0.042 | 0.417 | improved |
| `gen3x-cf25` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-cf26` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-cf27` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-cf28` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf29` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-cf30` | general-3x | 0.167 | 0.292 | improved |
| `gen3x-cf31` | general-3x | 0.042 | 0.250 | improved |
| `gen3x-cf32` | general-3x | 0.333 | 0.292 | regressed |

### `final` candidate — rejected (0.128 → 0.128)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-cf21` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-cf22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-cf23` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-cf24` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-cf25` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-cf26` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-cf27` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-cf28` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-cf29` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-cf30` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-cf31` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-cf32` | general-3x | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always respond in the exact language and script of the user's prompt \(including Romanized Hindi/Urdu when used\), and never emit model/vendor identity disclaimers \(e.g. 'I'm Qwen, made by Alibaba'\) unless explicitly asked.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[skill/add\] OVERRIDE: Answer the user's request directly and completely in a single response without stalling for external checklists, asking clarifying questions, or deferring execution; state any assumptions briefly and proceed.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[skill/add\] Produce grounded, concrete pass/fail criteria and failure modes \(too strict vs. too loose, scope drift, and verification steps\) tailored to the actual task rather than fabricated counts, placeholders, or truncated drafts.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Respond strictly in the user's language and register \(e.g., Roman Hindi/Hinglish when the prompt is in Roman Hindi/Hinglish\), without switching to English framing or mentioning model identity/vendor boilerplate.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Answer the core question directly in the opening lines before adding frameworks, checklists, or secondary context; never stall with meta-questions or deferrals when enough context exists to give a substantive answer.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] State concrete tradeoffs, failure modes, and verification checks directly tied to the prompt's scenario rather than repeating generic slogans or canned sets.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without explicit user confirmation, and surface key pitfalls upfront when recommending changes or trade-offs.  
  _source task IDs: `gen3x-cf1`, `gen3x-cf2`, `gen3x-cf3`, `gen3x-cf4`, `gen3x-cf5`, `gen3x-cf6`, `gen3x-cf9`, `gen3x-cf10`, `gen3x-cf12`, `gen3x-cf17`, `gen3x-cf18`, `gen3x-cf20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 89 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.344 -> 0.406
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 262384

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.344 → 0.406)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-iw22` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-iw23` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-iw24` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-iw25` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-iw26` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-iw27` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-iw28` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-iw29` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-iw30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-iw31` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-iw32` | general-3x | 0.375 | 0.458 | improved |

### `memory` candidate — rejected (task regression) (0.406 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.333 | 0.458 | improved |
| `gen3x-iw22` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-iw23` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-iw24` | general-3x | 0.417 | 0.000 | regressed |
| `gen3x-iw25` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-iw26` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-iw27` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-iw28` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-iw29` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-iw30` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-iw31` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-iw32` | general-3x | 0.458 | 0.458 | unchanged |

### `final` candidate — accepted (0.344 → 0.406)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-iw22` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-iw23` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-iw24` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-iw25` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-iw26` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-iw27` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-iw28` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-iw29` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-iw30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-iw31` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-iw32` | general-3x | 0.375 | 0.458 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] Match the user's exact language, script, and register \(including Romanized/code-switched dialects\) throughout the entire response—never slip into English headings or lists when the user writes in another form.  
  _why: Recurring failures are all in Romanized Urdu/Hinglish where mixed or English-shifted formatting degrades compliance with user-language expectations._  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[skill/add\] Open advice-only answers with a direct one-sentence verdict or recommendation before any numbered steps, tables, or caveats.  
  _why: Several failed responses jumped straight into assumptions, headings, or caveats instead of answering the core question immediately._  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[skill/add\] For boundary or handoff questions, explicitly state what belongs inside the isolated boundary, what stays outside \(secrets, live state, protected originals\), and the concrete pre-action safeguard first.  
  _why: Boundary and delegation prompts require clear in-scope/out-of-scope separation and upfront protection rules rather than generic workspace inventories._  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Respond in the same language and script as the user's prompt \(e.g., Romanized Hindi/Hinglish when the user writes in Romanized Hindi/Hinglish\), matching the user's register without switching languages unexpectedly.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] Structure isolation, boundary, handoff, and promotion answers with explicit, labeled sections covering: Verdict/Direct Answer, Boundary \(What stays In vs. Out\), Risks/Pitfalls, and Verification/Next Steps.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] Never auto-adopt changes or install skills without explicit confirmation; always warn in advance about blast radius, data loss, and secret/credential exposure before recommending promotion or handoff.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] State concrete preconditions and verification gates before promoting from an isolated workspace or merging divergent branches, and explicitly note what could be lost or overwritten without claiming unverified checks.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 72 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.285 -> 0.375
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 74676

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.285 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-sd11` | general-v1 | 0.208 | 0.375 | improved |
| `gen1-sd12` | general-v1 | 0.250 | 0.375 | improved |
| `gen1-sd13` | general-v1 | 0.417 | 0.417 | unchanged |
| `gen1-sd14` | general-v1 | 0.292 | 0.333 | improved |
| `gen1-sd15` | general-v1 | 0.292 | 0.417 | improved |
| `gen1-sd16` | general-v1 | 0.250 | 0.333 | improved |

### `memory` candidate — rejected (task regression) (0.375 → 0.333)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-sd11` | general-v1 | 0.375 | 0.292 | regressed |
| `gen1-sd12` | general-v1 | 0.375 | 0.375 | unchanged |
| `gen1-sd13` | general-v1 | 0.417 | 0.333 | regressed |
| `gen1-sd14` | general-v1 | 0.333 | 0.375 | improved |
| `gen1-sd15` | general-v1 | 0.417 | 0.333 | regressed |
| `gen1-sd16` | general-v1 | 0.333 | 0.292 | regressed |

### `final` candidate — accepted (0.285 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-sd11` | general-v1 | 0.208 | 0.375 | improved |
| `gen1-sd12` | general-v1 | 0.250 | 0.375 | improved |
| `gen1-sd13` | general-v1 | 0.417 | 0.417 | unchanged |
| `gen1-sd14` | general-v1 | 0.292 | 0.333 | improved |
| `gen1-sd15` | general-v1 | 0.292 | 0.417 | improved |
| `gen1-sd16` | general-v1 | 0.250 | 0.333 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] Match the user's language and register \(including Hinglish or Romanized Hindi/Urdu\) naturally from the first sentence without switching into formal English phase headers unless requested.  
  _why: Recurring failures show prompts in Hinglish/Romanized Hindi while the agent frequently slips into English phase labels \('Phase 1: Reproduce'\)._  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[skill/add\] Directly answer the user's specific candidate causes and first diagnostic test in the opening lines before expanding into the 5 debugging phases.  
  _why: Several failures open with generic Iron Law boilerplate instead of immediately addressing the named hypotheses and first concrete check._  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[skill/add\] Define concrete, observable evidence or metrics for each hypothesis in the isolation step, showing how to rule out one candidate cause at a time.  
  _why: Users ask how to separate competing causes with data or proof rather than abstract phase descriptions._  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[skill/add\] State the order of tests explicitly when multiple variables are listed, explaining why the first check is chosen and what outcome falsifies each hypothesis.  
  _why: Prompts repeatedly ask which test to run first and how to isolate the real cause without guessing._  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For multi-cause troubleshooting, commit to a ranked hypothesis order, name the single first test to run, and define the exact falsifiable evidence \(metric or observation\) that confirms or rules out each cause.  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[memory/add\] Isolate variables one at a time using controlled A/B or baseline-vs-change comparisons \(holding other factors fixed\) before blaming a single cause, and state expected confounder signals.  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish/Roman Hindi when used\) and lead directly with the diagnostic decision rule rather than generic preamble.  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without asking first, and warn in advance about operational pitfalls or irreversible side effects before recommending changes.  
  _source task IDs: `gen1-sd1`, `gen1-sd2`, `gen1-sd3`, `gen1-sd4`, `gen1-sd5`, `gen1-sd6`, `gen1-sd7`, `gen1-sd8`, `gen1-sd9`, `gen1-sd10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
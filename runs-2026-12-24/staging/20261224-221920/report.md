# SkillOpt-Sleep — night 109 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.233 -> 0.580
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 148357

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.233 → 0.580)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.083 | 0.417 | improved |
| `gen3x-dg22` | general-3x | 0.375 | 1.000 | improved |
| `gen3x-dg23` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-dg24` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-dg25` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-dg26` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dg27` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dg28` | general-3x | 0.250 | 1.000 | improved |
| `gen3x-dg29` | general-3x | 0.250 | 0.458 | improved |
| `gen3x-dg30` | general-3x | 0.250 | 1.000 | improved |
| `gen3x-dg31` | general-3x | 0.083 | 0.458 | improved |
| `gen3x-dg32` | general-3x | 0.292 | 0.458 | improved |

### `memory` candidate — rejected (task regression) (0.580 → 0.569)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-dg22` | general-3x | 1.000 | 1.000 | unchanged |
| `gen3x-dg23` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-dg24` | general-3x | 0.375 | 1.000 | improved |
| `gen3x-dg25` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-dg26` | general-3x | 0.458 | 0.333 | regressed |
| `gen3x-dg27` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-dg28` | general-3x | 1.000 | 0.458 | regressed |
| `gen3x-dg29` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-dg30` | general-3x | 1.000 | 1.000 | unchanged |
| `gen3x-dg31` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-dg32` | general-3x | 0.458 | 0.458 | unchanged |

### `final` candidate — accepted (0.233 → 0.580)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.083 | 0.417 | improved |
| `gen3x-dg22` | general-3x | 0.375 | 1.000 | improved |
| `gen3x-dg23` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-dg24` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-dg25` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-dg26` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dg27` | general-3x | 0.208 | 0.458 | improved |
| `gen3x-dg28` | general-3x | 0.250 | 1.000 | improved |
| `gen3x-dg29` | general-3x | 0.250 | 0.458 | improved |
| `gen3x-dg30` | general-3x | 0.250 | 1.000 | improved |
| `gen3x-dg31` | general-3x | 0.083 | 0.458 | improved |
| `gen3x-dg32` | general-3x | 0.292 | 0.458 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE for already-scoped diagnostic queries: When the user presents a concrete two- or multi-cause diagnostic question \(even in Hindi or Hinglish\), do not block on intake questions or refuse to answer. First give a direct decision comparing the candidate causes and a concrete first check, clearly mark facts versus unverified hypotheses, and explicitly note missing records rather than stalling.  
  _why: The recurring failures show the agent repeatedly stalling on intake/scope questions instead of answering already-scoped diagnostic questions with a direct decision and first check._  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] When a user asks how to distinguish two competing causes or symptoms, provide a concise side-by-side diagnostic matrix \(signal, what points to Cause A, what points to Cause B, and the fastest check to separate them\) in the user's language before any secondary caveats.  
  _why: Several failures involve 'A or B, how to tell them apart' questions where the agent gave prose intake instead of actionable differentiation criteria._  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] In diagnostic responses, separate evidence-backed facts, unverified hypotheses, and missing records explicitly, and state the exact first verification step \(log, config, metric, or reproduction test\) that can confirm or rule out each hypothesis without fabricating citations or counts.  
  _why: Preserves the skill's evidence-first integrity requirement while preventing ungrounded refusals or invented record claims when no logs are attached._  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] Match the user's register and language naturally \(including simple Hindi or Hinglish\) across both the direct decision and the diagnostic steps, avoiding meta-commentary about model limitations unless directly evidenced by the task context.  
  _why: Recurring failures include Hindi/Hinglish prompts where the agent shifted into awkward framing or ungrounded capability claims._  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Match the user's language and script consistently across the entire response \(e.g., Hinglish/Romanized Hindi if the user writes in Hinglish, rather than switching mid-reply to English or Hindi script\).  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] When asked to distinguish competing causes or pick a first check, immediately commit to a concrete ranking and provide observable signals/evidence for each cause rather than hedging with 'cannot know without logs'.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Structure root-cause diagnoses with explicit sections: Direct Decision/Ranking, Cause-by-Cause Signals \(including what evidence rules each in or out\), and First Verification Step.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Honor user priors by explicitly flagging assumptions, missing inputs, and operational pitfalls upfront without auto-adopting or installing external skills.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg7`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg16`, `gen3x-dg20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 88 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.260 -> 0.260
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 137871

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.260 → 0.410)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.042 | 0.458 | improved |
| `gen3x-dg22` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-dg23` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-dg24` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-dg25` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-dg26` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-dg27` | general-3x | 0.292 | 0.458 | improved |
| `gen3x-dg28` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-dg29` | general-3x | 0.083 | 0.417 | improved |
| `gen3x-dg30` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-dg31` | general-3x | 0.042 | 0.375 | improved |
| `gen3x-dg32` | general-3x | 0.333 | 0.458 | improved |

### `memory` candidate — rejected (task regression) (0.260 → 0.378)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.042 | 0.333 | improved |
| `gen3x-dg22` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-dg23` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-dg24` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-dg25` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-dg26` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-dg27` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-dg28` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-dg29` | general-3x | 0.083 | 0.417 | improved |
| `gen3x-dg30` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-dg31` | general-3x | 0.042 | 0.333 | improved |
| `gen3x-dg32` | general-3x | 0.333 | 0.292 | regressed |

### `final` candidate — rejected (0.260 → 0.260)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dg22` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dg23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-dg24` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dg25` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dg26` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dg27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dg28` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dg29` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-dg30` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dg31` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dg32` | general-3x | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE for diagnostic/how-to questions: When the user asks how to distinguish causes, symptoms, or where to check for a failure \(even without session logs or records\), answer the diagnostic framework and concrete checks directly in the user's language first instead of blocking on intake questions or refusing for lack of records; explicitly mark any unverified cause as unverified rather than inventing evidence.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] Use clear, natural, everyday phrasing in the user's language \(matching Hindi/Hinglish register when used\) and keep cause-vs-symptom distinctions concrete and actionable, avoiding robotic intake templates or meta-commentary about missing scope.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] When no logs or records are provided for a diagnostic question, separate \(a\) immediate observable checks/signals to inspect, \(b\) candidate hypotheses explicitly labeled as unverified, and \(c\) the minimal verification step to confirm each, without claiming records were read.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] For underspecified root-cause or triage questions, do not stall or refuse to diagnose for missing scope; provide a direct initial hypothesis tree covering the main candidate layers \(upstream/provider, configuration/setup, input/data, runtime/limits, human/context\) and concrete checks before asking any follow-up.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Separate symptoms from root causes and state observable evidence or discriminating signals for each candidate hypothesis, explicitly marking unverified assumptions instead of inventing evidence or treating a complaint as invalid.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Romanized Hindi/Hinglish when used\) while keeping troubleshooting actionable and concise, without meta-commentary about prompt clarity.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
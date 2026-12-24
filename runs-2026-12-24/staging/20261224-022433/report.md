# SkillOpt-Sleep — night 83 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.142 -> 0.142
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 150247

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.142 → 0.184)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-dg22` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-dg23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-dg24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg25` | general-3x | 0.125 | 0.208 | improved |
| `gen3x-dg26` | general-3x | 0.208 | 0.000 | regressed |
| `gen3x-dg27` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dg28` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg29` | general-3x | 0.042 | 0.167 | improved |
| `gen3x-dg30` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-dg31` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-dg32` | general-3x | 0.417 | 0.333 | regressed |

### `memory` candidate — rejected (task regression) (0.142 → 0.229)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg22` | general-3x | 0.000 | 1.000 | improved |
| `gen3x-dg23` | general-3x | 0.250 | 0.000 | regressed |
| `gen3x-dg24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg25` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-dg26` | general-3x | 0.208 | 0.000 | regressed |
| `gen3x-dg27` | general-3x | 0.375 | 0.292 | regressed |
| `gen3x-dg28` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-dg29` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-dg30` | general-3x | 0.292 | 0.458 | improved |
| `gen3x-dg31` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-dg32` | general-3x | 0.417 | 0.208 | regressed |

### `final` candidate — rejected (0.142 → 0.142)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dg21` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-dg24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg25` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-dg26` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dg27` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dg28` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg29` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-dg30` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dg31` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-dg32` | general-3x | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE \(language &amp; identity\): Always reply in the user's exact language and register \(including Hinglish or simple Hindi when used\), and never emit unrelated model/assistant identity disclaimers \(such as claiming to be another model or mentioning missing external sets\) unless explicitly asked.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] OVERRIDE \(scope &amp; evidence\): When a user asks how to distinguish causes or asks a scoped diagnostic question without attached logs, answer the diagnostic framework directly and concisely first, explicitly label unverified assumptions or missing records without fabricating dates/counts, and only ask for records if needed to verify a specific session.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[skill/add\] Warn in advance about the main pitfall of jumping straight to a fix or guessing a single layer when diagnosing failures \(e.g., mistaking symptoms for root cause or conflating provider, key, and configuration layers\), then provide the safest, most useful structured breakdown.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Match the user's language and script \(e.g., Hinglish/Romanized Hindi when asked in Romanized Hindi\) and keep the same language throughout; never switch to English or another script mid-reply.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] Never emit identity/boilerplate disclaimers \(such as 'You're talking to Muse' or 'This is Muse, a Meta model'\) or demand missing logs/records before giving a diagnostic answer.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_
- \[memory/add\] For troubleshooting or root-cause questions, lead directly with a concise triage or separation of candidate layers and the first concrete check instead of asking clarifying questions or stalling.  
  _source task IDs: `gen3x-dg1`, `gen3x-dg2`, `gen3x-dg3`, `gen3x-dg4`, `gen3x-dg5`, `gen3x-dg6`, `gen3x-dg7`, `gen3x-dg8`, `gen3x-dg9`, `gen3x-dg10`, `gen3x-dg11`, `gen3x-dg12`, `gen3x-dg13`, `gen3x-dg14`, `gen3x-dg15`, `gen3x-dg16`, `gen3x-dg17`, `gen3x-dg18`, `gen3x-dg19`, `gen3x-dg20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
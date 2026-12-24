# SkillOpt-Sleep — night 86 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.073 -> 0.073
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 170884

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.073 → 0.135)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ar22` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-ar23` | general-3x | 0.125 | 0.208 | improved |
| `gen3x-ar24` | general-3x | 0.000 | 0.042 | improved |
| `gen3x-ar25` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ar26` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ar27` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-ar28` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-ar29` | general-3x | 0.292 | 0.167 | regressed |
| `gen3x-ar30` | general-3x | 0.042 | 0.250 | improved |
| `gen3x-ar31` | general-3x | 0.000 | 0.208 | improved |
| `gen3x-ar32` | general-3x | 0.000 | 0.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.073 → 0.031)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar22` | general-3x | 0.125 | 0.000 | regressed |
| `gen3x-ar23` | general-3x | 0.125 | 0.000 | regressed |
| `gen3x-ar24` | general-3x | 0.000 | 0.083 | improved |
| `gen3x-ar25` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar26` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ar27` | general-3x | 0.042 | 0.000 | regressed |
| `gen3x-ar28` | general-3x | 0.083 | 0.000 | regressed |
| `gen3x-ar29` | general-3x | 0.292 | 0.083 | regressed |
| `gen3x-ar30` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-ar31` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ar32` | general-3x | 0.000 | 0.000 | unchanged |

### `final` candidate — rejected (0.073 → 0.073)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar22` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-ar23` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-ar24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar25` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar26` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ar27` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-ar28` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-ar29` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ar30` | general-3x | 0.042 | 0.042 | unchanged |
| `gen3x-ar31` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar32` | general-3x | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE for general/conceptual questions: Standing rule 2 \(announcing Agent Reach / platform / backend\) and platform-routing/search behavior apply ONLY when the user's task actually requires fetching live external data or operating a supported platform; do NOT emit 'using agent-reach, platform X via backend Y' or fabricate gathered platform results on conceptual, advice, verification-checklist, or policy questions.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[skill/add\] Language &amp; identity consistency: Respond in the exact language and script of the user's prompt \(e.g., Hinglish in Latin script for Romanized Hindi/Hinglish prompts, Devanagari for Hindi prompts\), without echoing the user's prompt back or inserting unsolicited assistant/provider identity preambles.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[skill/add\] Direct first-step answers: For 'what is the first step / how to check / where to look first' questions, lead immediately with the concrete first check or source rather than meta-framing or tangential tables.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Match the user's language and script strictly throughout the entire response \(for example, Romanized Hindi when the user writes in Romanized Hindi\); do not switch to Devanagari or English.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Omit assistant identity, creator, and backend-tool narration unless explicitly requested; start directly with the answer to the user's question.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without asking first, and state concrete first-step verification checks and pitfalls up front.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
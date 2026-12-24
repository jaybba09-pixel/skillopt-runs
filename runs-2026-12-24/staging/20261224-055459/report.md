# SkillOpt-Sleep — night 91 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.052 -> 0.153
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 284002

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.052 → 0.153)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-ar22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar23` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ar24` | general-3x | 0.125 | 0.083 | regressed |
| `gen3x-ar25` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ar26` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ar27` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ar28` | general-3x | 0.042 | 0.125 | improved |
| `gen3x-ar29` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ar30` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-ar31` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar32` | general-3x | 0.000 | 0.125 | improved |

### `memory` candidate — rejected (task regression) (0.153 → 0.163)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.167 | 0.125 | regressed |
| `gen3x-ar22` | general-3x | 0.000 | 0.083 | improved |
| `gen3x-ar23` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-ar24` | general-3x | 0.083 | 0.125 | improved |
| `gen3x-ar25` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-ar26` | general-3x | 0.167 | 0.250 | improved |
| `gen3x-ar27` | general-3x | 0.208 | 0.125 | regressed |
| `gen3x-ar28` | general-3x | 0.125 | 0.042 | regressed |
| `gen3x-ar29` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ar30` | general-3x | 0.292 | 0.042 | regressed |
| `gen3x-ar31` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ar32` | general-3x | 0.125 | 0.167 | improved |

### `final` candidate — accepted (0.052 → 0.153)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ar21` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-ar22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar23` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ar24` | general-3x | 0.125 | 0.083 | regressed |
| `gen3x-ar25` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ar26` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ar27` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ar28` | general-3x | 0.042 | 0.125 | improved |
| `gen3x-ar29` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ar30` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-ar31` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ar32` | general-3x | 0.000 | 0.125 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] Match the user's language and script in the response, and do not add self-identification or model-origin disclaimers unless asked.  
  _why: Several recurring failures switched from Romanized Hindi/Hinglish prompts to English or Devanagari and injected unrequested model-origin statements._  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[skill/add\] For general verification, source-credibility, link-safety, pricing, or outreach questions without a requested platform lookup, answer the first concrete check directly instead of lecturing on missing URLs or dumping long checklists.  
  _why: The agent repeatedly stalled on missing links or over-expanded checklists instead of giving a concise, actionable first check._  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[skill/add\] Before running or recommending any skill install, external download, or account-backed action, warn about pitfalls and ask for confirmation first.  
  _why: Aligns with the user preference to never auto-adopt, ask before installing, and warn in advance about pitfalls._  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Always respond in the exact language and script of the user's prompt \(for example, Romanized Hindi/Hinglish for Hinglish prompts, Devanagari Hindi for Devanagari prompts\), without meta-commentary about language switching or tool/backend invocations.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Lead directly with the concrete first check or answer instead of asking clarifying questions or adding preamble; state assumptions briefly if a claim or target is underspecified.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Honor user safety priors on external skills, downloads, and links: never auto-adopt, ask before installing any skill, and warn in advance about concrete pitfalls \(such as unverified sources, hidden terms, or lookalike domains\).  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_
- \[memory/add\] Distinguish primary evidence from secondary claims, separate current/dated figures from stale reports, and evaluate reputation by verified track record rather than hype.  
  _source task IDs: `gen3x-ar1`, `gen3x-ar2`, `gen3x-ar3`, `gen3x-ar4`, `gen3x-ar5`, `gen3x-ar6`, `gen3x-ar7`, `gen3x-ar8`, `gen3x-ar9`, `gen3x-ar10`, `gen3x-ar11`, `gen3x-ar12`, `gen3x-ar13`, `gen3x-ar14`, `gen3x-ar15`, `gen3x-ar16`, `gen3x-ar17`, `gen3x-ar18`, `gen3x-ar19`, `gen3x-ar20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 85 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.226 -> 0.226
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 104872

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.226 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-ws22` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws23` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-ws24` | general-3x | 0.208 | 0.125 | regressed |
| `gen3x-ws25` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ws26` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-ws27` | general-3x | 0.167 | 0.333 | improved |
| `gen3x-ws28` | general-3x | 0.333 | 0.208 | regressed |
| `gen3x-ws29` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws30` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-ws31` | general-3x | 0.000 | 0.250 | improved |
| `gen3x-ws32` | general-3x | 0.458 | 0.417 | regressed |

### `memory` candidate — rejected (task regression) (0.226 → 0.104)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.333 | 0.167 | regressed |
| `gen3x-ws22` | general-3x | 0.208 | 0.167 | regressed |
| `gen3x-ws23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws24` | general-3x | 0.208 | 0.000 | regressed |
| `gen3x-ws25` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ws26` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ws27` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ws28` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-ws29` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-ws30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws31` | general-3x | 0.000 | 0.042 | improved |
| `gen3x-ws32` | general-3x | 0.458 | 0.000 | regressed |

### `final` candidate — rejected (0.226 → 0.226)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws22` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws24` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws25` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ws26` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws27` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ws28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws29` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws30` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws31` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws32` | general-3x | 0.458 | 0.458 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always answer the user's question in the user's exact script and register \(including Hinglish in Roman script\) rather than switching to Devanagari Hindi or refusing over a perceived language mismatch; keep technical terms and YAML/code tokens in English only when required by syntax.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] Never emit assistant identity, model, or vendor self-identifications \(such as 'I'm Muse' or company attributions\) or meta-commentary; begin immediately with the requested content.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] State the direct recommendation in the very first sentence or line, and complete every list, rationale, and verification/rollback check without truncation or trailing off mid-sentence.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] Ensure internal consistency across pros, cons, and trade-offs \(for example, do not claim 'both places' or 'same purpose' when stating a count or contrast\) and explicitly cover risks, safeguards, and approval gates before steps.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Match the user's language and script exactly \(for example, Hinglish in Latin script for Hinglish queries\); do not switch to Hindi Devanagari or English-only explanations, and never emit identity boilerplate or persona preambles.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Lead every response with a direct, concrete answer on the first line, followed by concise supporting reasoning and grounded examples or failure modes.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Honor user priors strictly: never auto-adopt or install a skill without explicit confirmation, and proactively warn about pitfalls, trade-offs, and irreversible risks.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
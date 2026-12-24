# SkillOpt-Sleep — night 84 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.177 -> 0.177
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 90413

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.177 → 0.208)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-iw22` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-iw23` | general-3x | 0.208 | 0.375 | improved |
| `gen3x-iw24` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-iw25` | general-3x | 0.208 | 0.083 | regressed |
| `gen3x-iw26` | general-3x | 0.250 | 0.125 | regressed |
| `gen3x-iw27` | general-3x | 0.083 | 0.250 | improved |
| `gen3x-iw28` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-iw29` | general-3x | 0.333 | 0.125 | regressed |
| `gen3x-iw30` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-iw31` | general-3x | 0.333 | 0.125 | regressed |
| `gen3x-iw32` | general-3x | 0.125 | 0.375 | improved |

### `memory` candidate — rejected (task regression) (0.177 → 0.135)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.083 | 0.000 | regressed |
| `gen3x-iw22` | general-3x | 0.208 | 0.000 | regressed |
| `gen3x-iw23` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-iw24` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-iw25` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-iw26` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-iw27` | general-3x | 0.083 | 0.000 | regressed |
| `gen3x-iw28` | general-3x | 0.083 | 0.333 | improved |
| `gen3x-iw29` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-iw30` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-iw31` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-iw32` | general-3x | 0.125 | 0.000 | regressed |

### `final` candidate — rejected (0.177 → 0.177)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-iw21` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-iw22` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-iw23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-iw24` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-iw25` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-iw26` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-iw27` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-iw28` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-iw29` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-iw30` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-iw31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-iw32` | general-3x | 0.125 | 0.125 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and register strictly—including Romanized/transliterated regional languages \(such as Roman Urdu/Hindi\)—without switching to English, unrelated scripts, or boilerplate self-identification.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[skill/add\] Answer the prompt directly on the first turn without asking clarifying questions or stalling when the request is already clear enough to give actionable boundaries, trade-offs, and steps; state assumptions briefly if needed.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[skill/add\] Keep technical terms and domain concepts accurate in context \(for example, Rust test isolation vs. unrelated words\), avoiding mistranslation or off-target analogies.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] Respond directly in the user's language and script without self-identification preambles \(never mention assistant names or creators\) or clarifying questions; answer the core question first.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] Preserve technical and domain terms accurately when answering in Roman Urdu or Hindi \(such as workspace, port, branch, snapshot, or live state\), and avoid literal mistranslations of idioms or homophones.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] When explaining isolation, testing, merging, or duplicate-run workflows, explicitly state the boundary \(what stays untouched vs. isolated\), pre-change safeguards, risks/pitfalls, and what can be lost or overwritten during sync.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without explicit user confirmation, and warn in advance about isolation, overwrite, or merge pitfalls.  
  _source task IDs: `gen3x-iw1`, `gen3x-iw2`, `gen3x-iw3`, `gen3x-iw4`, `gen3x-iw5`, `gen3x-iw6`, `gen3x-iw7`, `gen3x-iw8`, `gen3x-iw9`, `gen3x-iw10`, `gen3x-iw11`, `gen3x-iw12`, `gen3x-iw13`, `gen3x-iw14`, `gen3x-iw15`, `gen3x-iw16`, `gen3x-iw17`, `gen3x-iw18`, `gen3x-iw19`, `gen3x-iw20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 112 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.361 -> 0.361
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 122509

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.361 → 0.389)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ws13` | general-24 | 0.458 | 0.417 | regressed |
| `gen24b-ws14` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws15` | general-24 | 0.375 | 0.417 | improved |
| `gen24b-ws16` | general-24 | 0.375 | 0.417 | improved |
| `gen24b-ws17` | general-24 | 0.292 | 0.458 | improved |
| `gen24b-ws18` | general-24 | 0.333 | 0.208 | regressed |
| `gen24b-ws19` | general-24 | 0.417 | 0.458 | improved |
| `gen24b-ws20` | general-24 | 0.250 | 0.417 | improved |
| `gen24b-ws21` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws22` | general-24 | 0.292 | 0.458 | improved |
| `gen24b-ws23` | general-24 | 0.417 | 0.333 | regressed |
| `gen24b-ws24` | general-24 | 0.375 | 0.333 | regressed |

### `memory` candidate — rejected (task regression) (0.361 → 0.344)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ws13` | general-24 | 0.458 | 0.458 | unchanged |
| `gen24b-ws14` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws15` | general-24 | 0.375 | 0.458 | improved |
| `gen24b-ws16` | general-24 | 0.375 | 0.000 | regressed |
| `gen24b-ws17` | general-24 | 0.292 | 0.375 | improved |
| `gen24b-ws18` | general-24 | 0.333 | 0.375 | improved |
| `gen24b-ws19` | general-24 | 0.417 | 0.375 | regressed |
| `gen24b-ws20` | general-24 | 0.250 | 0.417 | improved |
| `gen24b-ws21` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws22` | general-24 | 0.292 | 0.333 | improved |
| `gen24b-ws23` | general-24 | 0.417 | 0.333 | regressed |
| `gen24b-ws24` | general-24 | 0.375 | 0.250 | regressed |

### `final` candidate — rejected (0.361 → 0.361)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-ws13` | general-24 | 0.458 | 0.458 | unchanged |
| `gen24b-ws14` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws15` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws16` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws17` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24b-ws18` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-ws19` | general-24 | 0.417 | 0.417 | unchanged |
| `gen24b-ws20` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-ws21` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-ws22` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24b-ws23` | general-24 | 0.417 | 0.417 | unchanged |
| `gen24b-ws24` | general-24 | 0.375 | 0.375 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: For Romanized Hindi / Hinglish queries, answer strictly in natural Romanized Hindi \(Hinglish\) matching the user's script and register—never switch to Devanagari or English-only prose, and avoid copying future/unverified dates or speculative byte/check counts from earlier turns.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_
- \[skill/add\] Start every advisory response with an explicit direct recommendation, pitfall warnings \(impact plus preventive/rollback checks\), and complete numbered/bulleted steps before concluding with a concrete verification or rollback check; never truncate mid-sentence or omit required YAML frontmatter fields \(&\#96;name&\#96; and &\#96;description&\#96;\) when explaining skill structure.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_
- \[skill/add\] When comparing rules versus examples or diagnosing skill-vs-reader failures, give a balanced, evidence-backed verdict \(what each does best, boundary conditions, and how to isolate whether the doc or the reader failed\) rather than a one-sided slogan, and state explicitly that installation requires user approval.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_
- \[memory/add\] Respond in the same language and script as the user prompt, and avoid truncated sentences or mid-thought cutoffs.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_
- \[memory/add\] When giving skill-authoring or maintenance advice, state explicit scope boundaries, concrete keep/cut criteria, and non-destructive adoption rules without auto-adopting or installing skills.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_
- \[memory/add\] Lead with the direct answer first, then provide concise rules, concrete examples, and conflict/pitfall warnings rather than unverified approvals or filler.  
  _source task IDs: `gen24b-ws1`, `gen24b-ws2`, `gen24b-ws3`, `gen24b-ws4`, `gen24b-ws5`, `gen24b-ws6`, `gen24b-ws7`, `gen24b-ws8`, `gen24b-ws9`, `gen24b-ws10`, `gen24b-ws11`, `gen24b-ws12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
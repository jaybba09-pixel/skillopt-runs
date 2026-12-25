# SkillOpt-Sleep — night 96 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.198 -> 0.198
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 80123

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.198 → 0.170)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.417 | 0.208 | regressed |
| `gen3x-ws22` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-ws23` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-ws24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws25` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-ws26` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-ws27` | general-3x | 0.458 | 0.000 | regressed |
| `gen3x-ws28` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-ws29` | general-3x | 0.167 | 0.000 | regressed |
| `gen3x-ws30` | general-3x | 0.167 | 0.208 | improved |
| `gen3x-ws31` | general-3x | 0.417 | 0.208 | regressed |
| `gen3x-ws32` | general-3x | 0.000 | 0.000 | unchanged |

### `memory` candidate — rejected (task regression) (0.198 → 0.285)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.417 | 0.167 | regressed |
| `gen3x-ws22` | general-3x | 0.000 | 0.458 | improved |
| `gen3x-ws23` | general-3x | 0.250 | 0.458 | improved |
| `gen3x-ws24` | general-3x | 0.000 | 0.292 | improved |
| `gen3x-ws25` | general-3x | 0.000 | 0.167 | improved |
| `gen3x-ws26` | general-3x | 0.208 | 0.250 | improved |
| `gen3x-ws27` | general-3x | 0.458 | 0.333 | regressed |
| `gen3x-ws28` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws29` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ws30` | general-3x | 0.167 | 0.083 | regressed |
| `gen3x-ws31` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-ws32` | general-3x | 0.000 | 0.417 | improved |

### `final` candidate — rejected (0.198 → 0.198)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-ws22` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws23` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ws24` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws25` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws26` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws27` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-ws28` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws29` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ws30` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-ws31` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-ws32` | general-3x | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always answer the user's question directly in the first sentence without filler, preambles, identity/model disclaimers, or clarifying questions that defer the answer; mirror the exact script and register of the user's prompt \(including Hinglish when the user writes Hinglish\).  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[skill/add\] Apply YAGNI strictly to skill rules and edits: first check whether an existing rule or mechanism already covers the need, prune redundant rules or features, and keep any new rule or example to the smallest concrete form.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[skill/add\] State concrete triggers, conflict-resolution precedence, and one short boundary example for any 'always' or 'never' rule so readers do not overgeneralize or misapply conflicting instructions.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish\) from the first line, and never output model/vendor identity preambles or unrelated meta-disclaimers.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[memory/add\] Lead with a direct, concrete answer on line 1 stating purpose, exact action, and expected outcome; keep high-signal rules, pitfalls, and a minimal example before any elaboration.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[memory/add\] Apply YAGNI and safe-adoption priors: check whether a rule or skill is already covered, ask before installing or auto-adopting skills, and state concrete pitfalls plus boundaries for always/never rules.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_
- \[memory/add\] When resolving conflicting rules or testing a skill, state explicit precedence/overrides and verify behavior with concrete pass/fail checks rather than prose summaries.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws17`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 90 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.306 -> 0.306
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 167829

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.306 → 0.267)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.000 | 0.333 | improved |
| `gen3x-ws22` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-ws23` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-ws24` | general-3x | 0.292 | 0.000 | regressed |
| `gen3x-ws25` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-ws26` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-ws27` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-ws28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws29` | general-3x | 0.292 | 0.458 | improved |
| `gen3x-ws30` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws31` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-ws32` | general-3x | 0.333 | 0.417 | improved |

### `memory` candidate — rejected (task regression) (0.306 → 0.240)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.000 | 0.375 | improved |
| `gen3x-ws22` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-ws23` | general-3x | 0.458 | 0.000 | regressed |
| `gen3x-ws24` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-ws25` | general-3x | 0.375 | 0.292 | regressed |
| `gen3x-ws26` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-ws27` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-ws28` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-ws29` | general-3x | 0.292 | 0.083 | regressed |
| `gen3x-ws30` | general-3x | 0.292 | 0.333 | improved |
| `gen3x-ws31` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-ws32` | general-3x | 0.333 | 0.000 | regressed |

### `final` candidate — rejected (0.306 → 0.306)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ws21` | general-3x | 0.000 | 0.000 | unchanged |
| `gen3x-ws22` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-ws23` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-ws24` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws25` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ws26` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws27` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws28` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ws29` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws30` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-ws31` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-ws32` | general-3x | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE identity/self-identification boilerplate: never emit model, vendor, or assistant self-introductions \(such as 'I'm Qwen' or 'Alibaba built me'\); start directly with the requested answer.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] Always finish every sentence, example, quote, list item, and verification/rollback check with complete, untruncated phrasing—never cut off mid-sentence or leave a trailing fragment.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] For advisory answers, match the user's exact register and script \(including Hinglish in Roman script when the user writes Hinglish, rather than switching to Devanagari Hindi\), and explain why that language/script choice fits.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[skill/add\] Give the direct verdict or recommendation first, then provide concrete, non-generic operational criteria \(e.g., scope boundaries, naming/collision risks, paired pass/fail examples, and explicit rollback checks\) before any secondary caveats.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Match the user's language and script register throughout the entire response \(including Hinglish prompts, avoiding unexpected script switches or unrequested self-identification\).  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills; require explicit user confirmation before installing, overwriting, or modifying any skill, and state concrete risks and pitfalls in advance.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Lead with a direct, concrete answer to both parts of 'what' and 'why' questions, then structure guidance with concise trade-offs and paired valid/invalid examples where rules can be misread.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_
- \[memory/add\] Scope skill boundaries conservatively: distinguish 'always/never' rules from context-bound conditions, and recommend editing in place versus creating a new skill based on scope and audience overlap.  
  _source task IDs: `gen3x-ws1`, `gen3x-ws2`, `gen3x-ws3`, `gen3x-ws4`, `gen3x-ws5`, `gen3x-ws6`, `gen3x-ws7`, `gen3x-ws8`, `gen3x-ws9`, `gen3x-ws10`, `gen3x-ws11`, `gen3x-ws12`, `gen3x-ws13`, `gen3x-ws14`, `gen3x-ws15`, `gen3x-ws16`, `gen3x-ws17`, `gen3x-ws18`, `gen3x-ws19`, `gen3x-ws20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
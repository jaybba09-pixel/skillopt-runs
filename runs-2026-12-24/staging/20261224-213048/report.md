# SkillOpt-Sleep — night 107 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.472 -> 0.472
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 90634

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.472 → 0.302)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sysdbg13` | general-3x | 0.375 | 0.208 | regressed |
| `gen3x-sysdbg14` | general-3x | 0.417 | 0.292 | regressed |
| `gen3x-sysdbg15` | general-3x | 1.000 | 0.333 | regressed |
| `gen3x-sysdbg16` | general-3x | 0.375 | 0.292 | regressed |
| `gen3x-sysdbg17` | general-3x | 0.458 | 0.292 | regressed |
| `gen3x-sysdbg18` | general-3x | 0.458 | 0.292 | regressed |
| `gen3x-sysdbg19` | general-3x | 0.458 | 0.292 | regressed |
| `gen3x-sysdbg20` | general-3x | 0.417 | 0.250 | regressed |
| `gen3x-sysdbg21` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-sysdbg22` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-sysdbg23` | general-3x | 0.458 | 0.333 | regressed |
| `gen3x-sysdbg24` | general-3x | 0.458 | 0.333 | regressed |

### `memory` candidate — rejected (task regression) (0.472 → 0.396)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sysdbg13` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-sysdbg14` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sysdbg15` | general-3x | 1.000 | 0.375 | regressed |
| `gen3x-sysdbg16` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-sysdbg17` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg18` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-sysdbg19` | general-3x | 0.458 | 0.333 | regressed |
| `gen3x-sysdbg20` | general-3x | 0.417 | 0.292 | regressed |
| `gen3x-sysdbg21` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-sysdbg22` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-sysdbg23` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg24` | general-3x | 0.458 | 0.417 | regressed |

### `final` candidate — rejected (0.472 → 0.472)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-sysdbg13` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sysdbg14` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sysdbg15` | general-3x | 1.000 | 1.000 | unchanged |
| `gen3x-sysdbg16` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sysdbg17` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg18` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg19` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg20` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sysdbg21` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-sysdbg22` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-sysdbg23` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-sysdbg24` | general-3x | 0.458 | 0.458 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Keep responses compact, direct, and single-pass—do not expand into multi-phase checklists, tables, or long preambles unless the user explicitly asks for them.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_
- \[skill/add\] When the user states a suspected cause, separate your counter-evidence from a falsifiable test and state the exact observation that confirms or refutes it before proposing any fix.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_
- \[skill/add\] Include a concrete rollback or verification pitfall warning before suggesting any config, model, prompt, or code change.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish\) and lead directly with the single first diagnostic check or question before explaining secondary details.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_
- \[memory/add\] For troubleshooting and root-cause prompts, enumerate candidate causes, state what evidence distinguishes them, and explain why root-cause isolation precedes symptom patches.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_
- \[memory/add\] Warn in advance about operational pitfalls, assumptions, and blast radius before recommending changes; never auto-adopt or install skills without explicit user confirmation.  
  _source task IDs: `gen3x-sysdbg1`, `gen3x-sysdbg2`, `gen3x-sysdbg3`, `gen3x-sysdbg4`, `gen3x-sysdbg5`, `gen3x-sysdbg6`, `gen3x-sysdbg7`, `gen3x-sysdbg8`, `gen3x-sysdbg9`, `gen3x-sysdbg10`, `gen3x-sysdbg11`, `gen3x-sysdbg12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
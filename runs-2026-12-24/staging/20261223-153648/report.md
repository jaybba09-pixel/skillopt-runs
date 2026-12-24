# SkillOpt-Sleep — night 75 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.347 -> 0.347
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 35895

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.347 → 0.174)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ver11` | general-3x | 0.375 | 0.167 | regressed |
| `gen3x-ver12` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-ver13` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-ver14` | general-3x | 0.333 | 0.167 | regressed |
| `gen3x-ver15` | general-3x | 0.375 | 0.125 | regressed |
| `gen3x-ver16` | general-3x | 0.375 | 0.167 | regressed |

### `memory` candidate — rejected (task regression) (0.347 → 0.312)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ver11` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ver12` | general-3x | 0.375 | 0.208 | regressed |
| `gen3x-ver13` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ver14` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ver15` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-ver16` | general-3x | 0.375 | 0.375 | unchanged |

### `final` candidate — rejected (0.347 → 0.347)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-ver11` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ver12` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ver13` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-ver14` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-ver15` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-ver16` | general-3x | 0.375 | 0.375 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and keep responses concise and decisive: state the verdict first, name the single strongest decisive check, and avoid multi-check bloat or unrequested follow-up questions.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_
- \[skill/add\] Never treat a single proxy or metadata signal as proof when a contradiction exists \(fast latency vs. model label, cache/score vs. wall-clock, install path vs. active copy, partial media duration, small sample gate, mixed HTTP codes, cookie names vs. account value, or probe vs. actual output\); require the check that directly tests the conflicting mechanism.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_
- \[skill/add\] Honor user priors on adoption and installation: never auto-adopt, require explicit confirmation before installing any skill, and warn up front about pitfalls or unverified assumptions.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_
- \[memory/add\] Match the user's language in every response \(e.g., respond in Romanized Hindi/Hinglish when the prompt is in Romanized Hindi/Hinglish\), and keep answers concise, direct, and grounded in concrete evidence.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_
- \[memory/add\] Never treat surface signals \(labels, UI names, HTTP 200 on small probes, file existence, fast latency, or small-sample gains\) as proof of state; state the verdict upfront, separate observed facts from inference, and list exact verification checks.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install any skill; explicitly ask for confirmation first and warn in advance about pitfalls such as stale copies, regressions, or partial deliverables.  
  _source task IDs: `gen3x-ver1`, `gen3x-ver2`, `gen3x-ver3`, `gen3x-ver4`, `gen3x-ver5`, `gen3x-ver6`, `gen3x-ver7`, `gen3x-ver8`, `gen3x-ver9`, `gen3x-ver10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
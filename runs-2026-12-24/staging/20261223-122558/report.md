# SkillOpt-Sleep — night 73 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.111 -> 0.111
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 100838

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.111 → 0.139)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-bs11` | general-v1 | 0.167 | 0.125 | regressed |
| `gen1-bs12` | general-v1 | 0.125 | 0.125 | unchanged |
| `gen1-bs13` | general-v1 | 0.208 | 0.125 | regressed |
| `gen1-bs14` | general-v1 | 0.083 | 0.167 | improved |
| `gen1-bs15` | general-v1 | 0.042 | 0.208 | improved |
| `gen1-bs16` | general-v1 | 0.042 | 0.083 | improved |

### `memory` candidate — rejected (task regression) (0.111 → 0.132)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-bs11` | general-v1 | 0.167 | 0.208 | improved |
| `gen1-bs12` | general-v1 | 0.125 | 0.125 | unchanged |
| `gen1-bs13` | general-v1 | 0.208 | 0.083 | regressed |
| `gen1-bs14` | general-v1 | 0.083 | 0.083 | unchanged |
| `gen1-bs15` | general-v1 | 0.042 | 0.125 | improved |
| `gen1-bs16` | general-v1 | 0.042 | 0.167 | improved |

### `final` candidate — rejected (0.111 → 0.111)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-bs11` | general-v1 | 0.167 | 0.167 | unchanged |
| `gen1-bs12` | general-v1 | 0.125 | 0.125 | unchanged |
| `gen1-bs13` | general-v1 | 0.208 | 0.208 | unchanged |
| `gen1-bs14` | general-v1 | 0.083 | 0.083 | unchanged |
| `gen1-bs15` | general-v1 | 0.042 | 0.042 | unchanged |
| `gen1-bs16` | general-v1 | 0.042 | 0.042 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE conflicting gating and playback instructions in this skill: always deliver the complete requested brainstorm and concrete options immediately in the first response, even when the request is underspecified or lacks an explicit budget, audience, or approval.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[skill/add\] Honor exact requested counts, constraints, and formats in the first reply \(for example, exact idea counts, time or budget limits, and device constraints\), and state any assumptions explicitly without inventing budgets or metrics.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[skill/add\] Structure every brainstorming reply as: \(1\) a brief goal and constraint echo, \(2\) 2-3 distinct approaches with tradeoffs, one recommendation, and a reversible first step, and \(3\) at most 1-5 high-impact personalizing questions at the end.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install skills, and warn once in advance about concrete pitfalls or risks before any purchase, install, or irreversible change.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[memory/add\] Deliver the requested ideas, plans, or items immediately in the opening lines without goal restatements, meta-framing, or assumption disclaimers; mirror the user's exact language and script register \(such as Romanized Hindi/Hinglish\) throughout.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[memory/add\] Honor every explicit quantity, time cap, and constraint from the prompt in each item \(for example, exact idea counts, daily time budgets, device limits, or no-cost rules\) and label any unstated assumptions only briefly at the end.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[memory/add\] Present options as concise, scannable, actionable items with concrete execution steps and upfront pitfalls or trade-offs, avoiding filler explanations before the list.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_
- \[memory/add\] Never auto-adopt skills or install external tools without asking first; surface capability or workflow risks before recommending them.  
  _source task IDs: `gen1-bs1`, `gen1-bs2`, `gen1-bs3`, `gen1-bs4`, `gen1-bs5`, `gen1-bs6`, `gen1-bs7`, `gen1-bs8`, `gen1-bs9`, `gen1-bs10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
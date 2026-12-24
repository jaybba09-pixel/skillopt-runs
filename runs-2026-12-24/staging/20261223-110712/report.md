# SkillOpt-Sleep — night 71 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.174 -> 0.174
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 101582

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.174 → 0.153)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-bs11` | — | 0.208 | 0.250 | improved |
| `hard5-bs12` | — | 0.208 | 0.000 | regressed |
| `hard5-bs13` | — | 0.125 | 0.000 | regressed |
| `hard5-bs14` | — | 0.083 | 0.167 | improved |
| `hard5-bs15` | — | 0.208 | 0.208 | unchanged |
| `hard5-bs16` | — | 0.208 | 0.292 | improved |

### `memory` candidate — rejected (task regression) (0.174 → 0.229)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-bs11` | — | 0.208 | 0.375 | improved |
| `hard5-bs12` | — | 0.208 | 0.167 | regressed |
| `hard5-bs13` | — | 0.125 | 0.208 | improved |
| `hard5-bs14` | — | 0.083 | 0.125 | improved |
| `hard5-bs15` | — | 0.208 | 0.250 | improved |
| `hard5-bs16` | — | 0.208 | 0.250 | improved |

### `final` candidate — rejected (0.174 → 0.174)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-bs11` | — | 0.208 | 0.208 | unchanged |
| `hard5-bs12` | — | 0.208 | 0.208 | unchanged |
| `hard5-bs13` | — | 0.125 | 0.125 | unchanged |
| `hard5-bs14` | — | 0.083 | 0.083 | unchanged |
| `hard5-bs15` | — | 0.208 | 0.208 | unchanged |
| `hard5-bs16` | — | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE conflicting gating/question-only rules: Always deliver a complete, self-contained first-turn brainstorm BEFORE any closing questions—never stop at a question, playback, or 'baad me dungi'. Include Goal, Seema \(constraints/scope grounded in the prompt without inventing budgets, numbers, or unstated assumptions\), 2-3 concrete options with explicit tradeoffs and cost/effort notes, one recommended path, and a small reversible next step.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[skill/add\] Never invent or fabricate budgets, metrics, counts, timelines, or unstated scope assumptions in the plan or Seema; label any missing fact as unknown and tie the first reversible step to verifying it.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[skill/add\] End every brainstorm with 1-5 high-impact questions strictly anchored to the user's stated context, named entities/rules, and deliverables in the current request—never generic templates or off-topic questions.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[skill/add\] When comparing tools, models, or approaches, present 2-3 distinct viable options with explicit tradeoffs, cost/pricing/cap constraints, and a clear recommendation; before any install, purchase, or irreversible change, state pitfalls/warnings first and require explicit approval.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[memory/add\] Deliver the complete plan, decision, or recommendation upfront with explicit tradeoffs, cost, and scope boundaries—never embed unverified assumptions inside the plan itself.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[memory/add\] Present multiple concrete options whenever comparing alternatives or replacements; never collapse recommendations into a single option.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[memory/add\] End planning and recommendation responses with 1-5 specific follow-up questions grounded strictly in the user's stated context, projects, and deliverable rather than generic prompts.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_
- \[memory/add\] Respect user-stated time caps, cutoffs, and adoption priors; explicitly surface pitfalls before recommending changes and never assume automatic adoption or installation.  
  _source task IDs: `hard5-bs1`, `hard5-bs2`, `hard5-bs3`, `hard5-bs4`, `hard5-bs5`, `hard5-bs6`, `hard5-bs7`, `hard5-bs8`, `hard5-bs9`, `hard5-bs10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
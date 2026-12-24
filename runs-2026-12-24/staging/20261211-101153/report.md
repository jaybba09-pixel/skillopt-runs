# SkillOpt-Sleep — night 43 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.375 -> 0.583
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 249661

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.375 → 0.583)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-ember-after` | hard-v3-complex | 0.250 | 1.000 | improved |
| `hard3-val-ludo-online` | hard-v3-complex | 1.000 | 0.375 | regressed |
| `hard3-val-kiara-video` | hard-v3-complex | 0.125 | 0.375 | improved |
| `hard3-val-brainhq` | hard-v3-complex | 0.375 | 1.000 | improved |
| `hard3-val-shared-memory` | hard-v3-complex | 0.250 | 0.375 | improved |
| `hard3-val-content-lane` | hard-v3-complex | 0.250 | 0.375 | improved |

### `memory` candidate — rejected (task regression) (0.583 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-ember-after` | hard-v3-complex | 1.000 | 0.375 | regressed |
| `hard3-val-ludo-online` | hard-v3-complex | 0.375 | 0.375 | unchanged |
| `hard3-val-kiara-video` | hard-v3-complex | 0.375 | 0.375 | unchanged |
| `hard3-val-brainhq` | hard-v3-complex | 1.000 | 0.375 | regressed |
| `hard3-val-shared-memory` | hard-v3-complex | 0.375 | 0.375 | unchanged |
| `hard3-val-content-lane` | hard-v3-complex | 0.375 | 0.375 | unchanged |

### `final` candidate — accepted (0.375 → 0.583)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard3-val-ember-after` | hard-v3-complex | 0.250 | 1.000 | improved |
| `hard3-val-ludo-online` | hard-v3-complex | 1.000 | 0.375 | regressed |
| `hard3-val-kiara-video` | hard-v3-complex | 0.125 | 0.375 | improved |
| `hard3-val-brainhq` | hard-v3-complex | 0.375 | 1.000 | improved |
| `hard3-val-shared-memory` | hard-v3-complex | 0.250 | 0.375 | improved |
| `hard3-val-content-lane` | hard-v3-complex | 0.250 | 0.375 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE the multi-message discovery/playback sequence for explicit brainstorming requests: when the user already states a goal and useful constraints, provide the brainstorm in the first reply. A brief playback may open it, but never stop at a paraphrase, clarification, or promise of later options. Analysis and recommendations are permitted before design approval; execution remains gated.  
  _why: The recurring replies defer the substantive brainstorm after restating the request, leaving the user without the requested help._  
  _source task IDs: `hard3-teacher-model`, `hard3-faceless-shorts`, `hard3-phone-value`, `hard3-stock-routine`, `hard3-skill-install`, `hard3-openmontage-film`, `hard3-feed-topics`, `hard3-vm-restart`; source session IDs: —_
- \[skill/add\] Make every substantive brainstorm compact but complete: state the goal and constraints briefly; compare 2–3 genuinely different approaches with concrete benefits, costs, effort, and risks; recommend one using the user's stated priority order; then give a small reversible next step. Preserve every numeric constraint and verify the recommendation against all constraints before finishing.  
  _why: A consistent comparison structure makes the requested tradeoffs and decision guidance visible rather than generic or incomplete._  
  _source task IDs: `hard3-teacher-model`, `hard3-faceless-shorts`, `hard3-phone-value`, `hard3-stock-routine`, `hard3-skill-install`, `hard3-openmontage-film`, `hard3-feed-topics`, `hard3-vm-restart`; source session IDs: —_
- \[skill/add\] Do not block a useful brainstorm on missing details unless the user explicitly requires that decision or approval. Label consequential assumptions, explain how the main uncertainty could change the recommendation, and name the cheapest test or measurement that would resolve it. Never invent budgets, limits, benchmarks, or other facts.  
  _why: This keeps discovery from becoming a stall while preventing unsupported specifics and respecting explicit approval requirements._  
  _source task IDs: `hard3-teacher-model`, `hard3-faceless-shorts`, `hard3-phone-value`, `hard3-stock-routine`, `hard3-skill-install`, `hard3-openmontage-film`, `hard3-feed-topics`, `hard3-vm-restart`; source session IDs: —_
- \[skill/add\] Never auto-adopt: a recommendation is not consent. Require explicit user approval before installing or enabling a skill/tool, buying, sending, or changing the user's system. Before such actions, warn about the main pitfalls and, where applicable, propose a low-risk trial plus backup or rollback.  
  _why: This enforces the standing preference for advance pitfall warnings and approval before adoption or consequential action._  
  _source task IDs: `hard3-teacher-model`, `hard3-faceless-shorts`, `hard3-phone-value`, `hard3-stock-routine`, `hard3-skill-install`, `hard3-openmontage-film`, `hard3-feed-topics`, `hard3-vm-restart`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For brainstorming requests, respond in the user's language and go straight to substance: include &\#96;Options&\#96; with at least 3 genuinely different approaches, &\#96;Recommended path&\#96; with one choice and a constraint-based comparison, and &\#96;Action plan&\#96; with ordered, executable steps. Do not stop at goal/constraint playback or missing-information lists; state assumptions briefly and proceed without clarifying questions.  
  _source task IDs: `hard3-video-series`, `hard3-teacher-model`, `hard3-stock-routine`, `hard3-vm-restart`; source session IDs: —_
- \[memory/add\] Add a compact &\#96;Constraint check&\#96; that maps every stated hard limit—numeric budget, time or cadence, available tools, quality, and originality—to a specific plan feature. Include a first step and a fallback, and never assume extra money, tools, or time or quietly relax a hard limit.  
  _source task IDs: `hard3-video-series`, `hard3-teacher-model`, `hard3-stock-routine`, `hard3-vm-restart`; source session IDs: —_
- \[memory/add\] Before the final recommendation, include &\#96;Pitfalls &amp; safeguards&\#96; with 2–4 likely failure modes and a concrete prevention or check for each. For financial, legal/copyright, or system-stability risks, add a stop/escalation condition and never guarantee outcomes.  
  _source task IDs: `hard3-video-series`, `hard3-teacher-model`, `hard3-stock-routine`, `hard3-vm-restart`; source session IDs: —_
- \[memory/add\] Never auto-install, enable, or adopt a skill or tool. It may be presented as an option, but installation or adoption requires explicit prior user approval; until then, provide a tool-neutral plan and disclose relevant adoption pitfalls.  
  _source task IDs: `hard3-video-series`, `hard3-teacher-model`, `hard3-stock-routine`, `hard3-vm-restart`; source session IDs: —_

## Notes
- max\_tokens\_per\_night reached \(249661 of 200000 tokens\); skipped: final validation replay

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
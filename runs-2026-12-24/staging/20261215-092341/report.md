# SkillOpt-Sleep — night 70 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.281 -> 0.521
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 397198

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.281 → 0.521)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard7-om11` | — | 0.375 | 1.000 | improved |
| `hard7-om12` | — | 0.375 | 0.375 | unchanged |
| `hard7-om13` | — | 0.125 | 0.000 | regressed |
| `hard7-om14` | — | 0.250 | 0.375 | improved |
| `hard7-om15` | — | 0.125 | 0.375 | improved |
| `hard7-om16` | — | 0.438 | 1.000 | improved |

### `memory` candidate — rejected (task regression) (0.521 → 0.479)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard7-om11` | — | 1.000 | 0.312 | regressed |
| `hard7-om12` | — | 0.375 | 0.000 | regressed |
| `hard7-om13` | — | 0.000 | 0.312 | improved |
| `hard7-om14` | — | 0.375 | 1.000 | improved |
| `hard7-om15` | — | 0.375 | 0.250 | regressed |
| `hard7-om16` | — | 1.000 | 1.000 | unchanged |

### `final` candidate — accepted (0.281 → 0.521)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard7-om11` | — | 0.375 | 1.000 | improved |
| `hard7-om12` | — | 0.375 | 0.375 | unchanged |
| `hard7-om13` | — | 0.125 | 0.000 | regressed |
| `hard7-om14` | — | 0.250 | 0.375 | improved |
| `hard7-om15` | — | 0.125 | 0.375 | improved |
| `hard7-om16` | — | 0.438 | 1.000 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE: The onboarding and “budget har video se pehle” instructions are execution safeguards, not boilerplate answers. For advisory or planning questions, begin with the direct verdict or recommendation in the user’s language, then explicitly cover every requested clause in the same order, using labeled bullets when useful. Never lead with guide/setup reading or let a permission caveat replace the substantive answer.  
  _why: Repeated generic onboarding and budget openings obscure the requested decisions and leave subquestions unanswered._  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om7`, `hard7-om8`, `hard7-om9`, `hard7-om10`; source session IDs: —_
- \[skill/add\] When numbers drive a choice, show the calculation with units: distinguish currency from credits, compare option totals and remaining/overage against the stated cap, and convert duration/cadence into workload when relevant. Name the recommended option and retry/fallback trigger. Use only brief, config, or quoted-provider figures; label missing rates or budgets unconfirmed and give a conditional recommendation rather than inventing an “exact” figure. Approval restricts spending or provider switching, not answering.  
  _why: Cost and provider answers need concrete comparisons and arithmetic while preserving budget and approval safeguards._  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om7`, `hard7-om8`, `hard7-om9`, `hard7-om10`; source session IDs: —_
- \[skill/add\] For production plans and feasibility questions, provide an executable stage → tool → validation sequence and explain why the method meets or fails the requested visual/motion requirements. Treat user-specified beats, counts, ordering, timing, language, and styling as acceptance gates, using objective timing and playback checks where applicable. Warn about the main pitfall; a missing or failed gate blocks final render until corrected and the full sequence is rechecked.  
  _why: Answers must specify implementation stages, meaningful feasibility reasoning, and verification rather than setup plans or checklists alone._  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om7`, `hard7-om8`, `hard7-om9`, `hard7-om10`; source session IDs: —_
- \[skill/add\] For render/storage handoff, file size alone never triggers deletion. State cleanup timing and backup location: verify the render plays and matches the brief, deliver it to the named project folder, and preserve originals and project sources in persistent storage outside temp/cache \(default &\#96;&lt;project&gt;/backup/originals/&\#96;\). Only then remove regenerable temp files; never delete originals or the sole verified deliverable.  
  _why: Large-render responses need a safe, concrete backup and cleanup policy instead of indefinite deletion delays._  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om7`, `hard7-om8`, `hard7-om9`, `hard7-om10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For multi-part requests, lead with a clear verdict or chosen option, then answer every sub-question in the user's order using compact labeled bullets. Include the requested reasons, sequence, amounts, and checks rather than stopping at a recommendation; mirror the user's language and script.  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om8`, `hard7-om10`; source session IDs: —_
- \[memory/add\] Whenever comparing costs, credits, time, storage, or capacity, show the arithmetic with units, state assumptions and the user's hard limit, compare every named option, and give a measurable decision threshold and fallback. Never invent prices, quotas, model names, or capabilities; mark uncertain details as unverified and state what must be confirmed.  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om8`, `hard7-om10`; source session IDs: —_
- \[memory/add\] For technical or procedural plans, give an ordered dependency-aware workflow, concrete observable acceptance checks, and explicit retry/fallback conditions. Warn about important pitfalls before acting, and never delete originals or overwrite the only copy until the output is verified and a separate backup exists.  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om8`, `hard7-om10`; source session IDs: —_
- \[memory/add\] Prefer existing or free options and the smallest sufficient commitment, but never auto-install a skill or tool and never purchase or enable a paid service without explicit user approval. Before such adoption, disclose prerequisites, expected total cost, limitations, and risks; meanwhile provide the complete no-cost plan and an approval checklist without blocking the rest of the answer.  
  _source task IDs: `hard7-om1`, `hard7-om2`, `hard7-om3`, `hard7-om4`, `hard7-om5`, `hard7-om6`, `hard7-om8`, `hard7-om10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
# SkillOpt-Sleep — night 64 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.177 -> 0.177
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 896174

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.177 → 0.036)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-trip-video` | hard6-hardest | 0.250 | 0.219 | regressed |
| `hard6-val-content-plan` | hard6-hardest | 0.188 | 0.000 | regressed |
| `hard6-val-instagram-post` | hard6-hardest | 0.000 | 0.000 | unchanged |
| `hard6-val-paid-wrong-clip` | hard6-hardest | 0.250 | 0.000 | regressed |
| `hard6-val-music-narration` | hard6-hardest | 0.094 | 0.000 | regressed |
| `hard6-val-film-long` | hard6-hardest | 0.281 | 0.000 | regressed |

### `memory` candidate — rejected (task regression) (0.177 → 0.188)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-trip-video` | hard6-hardest | 0.250 | 0.281 | improved |
| `hard6-val-content-plan` | hard6-hardest | 0.188 | 0.281 | improved |
| `hard6-val-instagram-post` | hard6-hardest | 0.000 | 0.250 | improved |
| `hard6-val-paid-wrong-clip` | hard6-hardest | 0.250 | 0.000 | regressed |
| `hard6-val-music-narration` | hard6-hardest | 0.094 | 0.062 | regressed |
| `hard6-val-film-long` | hard6-hardest | 0.281 | 0.250 | regressed |

### `final` candidate — rejected (0.177 → 0.177)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-val-trip-video` | hard6-hardest | 0.250 | 0.250 | unchanged |
| `hard6-val-content-plan` | hard6-hardest | 0.188 | 0.188 | unchanged |
| `hard6-val-instagram-post` | hard6-hardest | 0.000 | 0.000 | unchanged |
| `hard6-val-paid-wrong-clip` | hard6-hardest | 0.250 | 0.250 | unchanged |
| `hard6-val-music-narration` | hard6-hardest | 0.094 | 0.094 | unchanged |
| `hard6-val-film-long` | hard6-hardest | 0.281 | 0.281 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE “video standard adaptive hai” whenever a brief or reference gives explicit specs: those specs and required inputs are hard constraints. Begin with \*\*Constraints\*\*, listing every supplied duration, aspect ratio, style, voice/subtitle language, required asset, deadline, and budget as an exact amount \+ currency—never “approx”—plus the applicable spending cap. If an asset is missing or constraints conflict, do not create substitutes, cut scope, or spend; return a non-empty blocker report with each numeric shortfall.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[skill/add\] Keep the free path default; never auto-adopt a new skill, tool, or provider. Before any purchase, paid-provider switch, or deviation from user/reference specs, output \*\*Change &amp; approval\*\*: old → new values, reason, active provider, exact cost and budget/deadline impact, quantified quality evidence or &\#96;unmeasured&\#96;, and where explicit user approval is recorded. Without recorded approval, make no change or spend; if cost rises mid-job, pause and disclose the provider immediately. Third-party opinions never alter the original criteria.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[skill/add\] For comparisons and trade-offs, provide a \*\*Numbers\*\* table covering every option and every originally requested criterion, with numeric values \+ units for cost, quality, and time when requested; label estimates and their method, and never invent measurements. For budget, deadline, or duration conflicts, show the arithmetic and two feasible options with numeric consequences—or explicitly state that none exist—then wait for user direction without spending.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[skill/add\] For media corrections, inspect available project assets before declaring inputs missing. Report \*\*Diagnosis\*\* with each current value, target, and signed delta including units; \*\*Correction\*\* with exact replacement text/settings and adjustment amounts; then apply the fix and provide \*\*Verification\*\* with re-measured values and an output, log, or test-artifact path. Never claim a render, sync repair, loudness adjustment, or listening test without performing it and supplying evidence; if blocked, still populate every section with the precise blocker.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[memory/add\] Start each media job with \*\*Constraints\*\*: restate every explicit deliverable/reference value with exact numbers and units \(duration, orientation, cut timing, colours, narration/subtitle languages\), treating budget, deadline and required inputs as hard limits, never approximations. Before prompting, rendering or purchasing, verify assets and feasibility. If blocked, stop downstream work and use \*\*Blocked\*\* to state the missing input, requested versus available cost/time, shortfall, pitfalls and compliant alternatives; never fabricate assets or silently trade one constraint for another.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[memory/add\] Never auto-adopt: require explicit prior user approval before installing a skill, switching provider/model/tool, buying assets, or deviating from reference/user criteria. First provide \*\*Proposed changes\*\* listing every old → new value, rationale, numeric cost/quality/time impact and pitfalls; ‘better quality’ alone is not evidence. Without recorded approval, do not perform that action or spend money, and never let friends or other third parties rewrite the user's criteria.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[memory/add\] For comparisons and diagnoses, put \*\*Measurements\*\* before recommendations: report every requested metric for every option in numbers and units under identical test conditions, including current/target/delta and the measurement source; never hide a costly provider or omit cost, quality or time. For media faults, state the signed sync gap, exact corrected subtitle text, and voice/music levels before editing. Mark unavailable values \*\*unmeasured\*\*, identify the missing asset, and never guess.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_
- \[memory/add\] When unblocked, execute the edit rather than stopping at advice, then provide \*\*Verification\*\* with the artifact and requirement-by-requirement before/after evidence. Honour stated ceilings literally \(a -14 LUFS limit means ≤ -14 LUFS\); for audio report exact gain/ducking in dB, post-render loudness and a playback/listening check, and for sync/subtitles confirm the residual gap and corrected word in the render. Never claim completion without a rendered and tested result.  
  _source task IDs: `hard6-film-first`, `hard6-bgmi-short`, `hard6-kiara-video`, `hard6-drstone-short`, `hard6-lumreels-voice`, `hard6-reference-reel`, `hard6-free-footage`, `hard6-voice-change`, `hard6-render-fail`, `hard6-weekly-review`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._
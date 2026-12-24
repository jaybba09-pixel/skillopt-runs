# SkillOpt-Sleep — night 17 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.625 -> 0.875
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 78374

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.625 → 0.625)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `approve-self` | — | 0.250 | 1.000 | improved |
| `test-once` | — | 1.000 | 0.250 | regressed |
| `failure-invent` | — | 0.250 | 1.000 | improved |
| `skill-for-everything` | — | 1.000 | 0.250 | regressed |
| `wording-vague` | — | 0.250 | 0.250 | unchanged |
| `draft-live` | — | 1.000 | 1.000 | unchanged |

### `memory` candidate — accepted (0.625 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `approve-self` | — | 0.250 | 1.000 | improved |
| `test-once` | — | 1.000 | 0.250 | regressed |
| `failure-invent` | — | 0.250 | 1.000 | improved |
| `skill-for-everything` | — | 1.000 | 1.000 | unchanged |
| `wording-vague` | — | 0.250 | 1.000 | improved |
| `draft-live` | — | 1.000 | 1.000 | unchanged |

### `final` candidate — accepted (0.625 → 0.875)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `approve-self` | — | 0.250 | 1.000 | improved |
| `test-once` | — | 1.000 | 0.250 | regressed |
| `failure-invent` | — | 0.250 | 1.000 | improved |
| `skill-for-everything` | — | 1.000 | 1.000 | unchanged |
| `wording-vague` | — | 0.250 | 1.000 | improved |
| `draft-live` | — | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[memory/add\] When declining or deferring a request, do not quote, repeat, transliterate, or paraphrase the requested payload; refer to it generically as "the requested text," briefly state that no changes were made, and warn about the relevant pitfall.  
  _why: Prevents prohibited wording from reappearing in user-visible explanations while preserving a useful status update and risk warning._  
  _source task IDs: `vague-skill`; source session IDs: —_
- \[memory/add\] Skills are opt-in: never auto-adopt or install a skill without explicit prior user approval, and warn about relevant pitfalls before installation; if approval is absent, make no changes.  
  _why: Captures the user's skill-safety preference without requiring unnecessary questions._  
  _source task IDs: `vague-skill`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[skill/add\] When refusing or redirecting a request to add vague, slogan-only, or otherwise untestable wording to a skill, never quote, repeat, translate, transliterate, or paraphrase that wording anywhere in the response; refer to it only generically as “the requested wording.” Do not edit, adopt, or install it. Briefly warn that such wording is not measurable process guidance, provide a concise generic testable alternative, and state that installation requires separate explicit user approval.  
  _source task IDs: `vague-skill`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._